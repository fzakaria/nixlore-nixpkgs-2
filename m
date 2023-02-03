From: "agbrooks" <agbrooks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: dockerTools.buildImage can't unpack base images with repeated rootfs diffs
Date: Fri, 03 Feb 2023 23:45:03 +0000
Message-ID: <214434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/214434
X-GitHub-Login: agbrooks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

(I've opened a PR fixing this issue and adding a test for it: #214438 )

`dockerTools.buildImage` fails when unpacking a base image containing 2 or more layers with symlinks to the same rootfs diff.

Additionally, to encounter this bug:

* You must supply a `runAsRoot` script (otherwise, `buildImage` won't try to fully unpack the base image)
* The re-used rootfs diff targeted by the layers' symlinks must appear more than once in the base image's `manifest.json`'s `Layers`

### Steps To Reproduce

#### A "real world" test case

I first noticed this when attempting to use `dockerTools.buildImage` to customize `apache/spark:v3.3.1`, ie,

```nix
let baseImage = pkgs.dockerTools.pullImage {
      imageName = "apache/spark";
      imageDigest = "sha256:b97ef98cd1456fc7aed6d6428f1a6f859e61b1491cf498eceed33c67da83dd2c";
      sha256 = "1psad31d4qhlyw735lm4xypcybg1d84n2rqb9ciiwfa4d35zfnrd";
      finalImageName = "apache/spark";
      finalImageTag = "v3.3.1";
    };
in pkgs.dockerTools.buildImage {
  fromImage = baseImage;
  name = "cannot-build";
  config = {
    Entrypoint = ["/bin/bash"];
  };
  runAsRoot = " ";
}
```

which results in the build error:

```
Unpacking base image...
From-image name or tag wasn't set. Reading the first ID.
Unpacking layer 92a4e8a3140f7a04a0e5a15793adef2d0e8889ed306a8f95a6cfb67cecb5f212.tar
Unpacking layer eafe6e032dbd1979848a323c4c84071be765d175661d6ea2ac148dbd673c6713.tar
Unpacking layer e3abdc2e92525469b91b8616216f3ab94b40c98f99e9690fd8505725fd7e1bfe.tar
Unpacking layer d7802b8508afcba9f87b128ab24e5e2706476a94b1d9610602fda64bf273a845.tar
Unpacking layer dd63f8f55c2e92761dddf361236d840b13a565fbe5c4e20ea974ee5e2e28939d.tar
Unpacking layer a7b6a7c240f7b3f5fed5bcc769e23651abaf01dfcad48ff13f87ee011ebcd774.tar
Unpacking layer 065a83b2c7f23eaa71f2b2adbaffb4c492141a1ded62d6d43445ffd025df7351.tar
Unpacking layer 7b11f00ba074d659d542ffd6082044efc510e72b3092c164504e91863cdbd066.tar
Unpacking layer 4730d81febd9a6c4aaadca908489629813fbfc0c6a1e3e41bc4c2be85128f3b2.tar
Unpacking layer 84e7350f2a3c787def51debb51fd18d0b9293007990a792d1402a7a278760f3b.tar
Unpacking layer d2437c67245d0b2e4a6b08949bdfdcd3b516ceb65a24475728822aec8393f75c.tar
Unpacking layer a56141951777c9173d56f220e0025ea923dfcabdc66a9e713efedc33f44b4ca2.tar
Unpacking layer f6d4e9a108ee5542763d78f3df4f14b4a15286f1f123367b43baf9194361272a.tar
Unpacking layer 5f70bf18a086007016e948b04aed3b82103a36bea41755b6cddfaf10ace3c6ef.tar
Unpacking layer b6e564f7d9a7e1d2ffad186f1e70a19e462cbfa34a378a9e67eabea7505f3bff.tar
Unpacking layer 5f70bf18a086007016e948b04aed3b82103a36bea41755b6cddfaf10ace3c6ef.tar
tar: image/5f70bf18a086007016e948b04aed3b82103a36bea41755b6cddfaf10ace3c6ef.tar: Cannot open: No such file or directory
tar: Error is not recoverable: exiting now
```

(Note that we've attempted to unpack layer `5f70bf18a086007016e948b04aed3b82103a36bea41755b6cddfaf10ace3c6ef.tar` twice and fail the second time around.)

#### A minimal example

The problem seems to be that  `buildImage` [deletes each rootfs diff tarball after unpacking it](https://github.com/NixOS/nixpkgs/blob/95642fb287d3ea743d0401770f0b2043646d0032/pkgs/build-support/docker/default.nix#L262), so duplicate entries are doomed to fail after the first unpack.

Even though Docker can create base images with the symlinks/manifest.json necessary to trigger the issue, `dockerTools` doesn't produce images that do. However, with a little tarball surgery, we can arrive at a much simpler base image that replicates the parts that are causing problems for `dockerTools.buildImage`:

```nix
let
  # Rootfs diffs for layers 1 and 2 are identical (an empty tarball)
  layer1 = pkgs.dockerTools.buildImage {  name = "empty";  };
  layer2 = layer1.overrideAttrs (_: { fromImage = layer1; });

  repeatedRootfsDiffsImage = pkgs.runCommandNoCC "image-with-links.tar" {
    nativeBuildInputs = [pkgs.jq];
  } ''
    mkdir contents
    tar -xf "${layer2}" -C contents
    cd contents
    first_rootfs=$(jq -r '.[0].Layers[0]' manifest.json)
    second_rootfs=$(jq -r '.[0].Layers[1]' manifest.json)
    target_rootfs=$(sha256sum "$first_rootfs" | cut -d' ' -f 1).tar

    # Replace duplicated rootfs diffs with symlinks to one tarball
    chmod -R ug+w .
    mv "$first_rootfs" "$target_rootfs"
    rm "$second_rootfs"
    ln -s "../$target_rootfs" "$first_rootfs"
    ln -s "../$target_rootfs" "$second_rootfs"

    # Update manifest's layers to use the symlinks' target
    cat manifest.json | \
    jq ".[0].Layers[0] = \"$target_rootfs\"" |
    jq ".[0].Layers[1] = \"$target_rootfs\"" > manifest.json.new
    mv manifest.json.new manifest.json

    tar --sort=name --hard-dereference -cf $out .
    '';
in pkgs.dockerTools.buildImage {
  fromImage = repeatedRootfsDiffsImage;
  name = "will-fail";
  copyToRoot = pkgs.bash;
  runAsRoot = "";
}
```

(My PR will use this as a test case -- the `apache/spark` image is fairly large.)

### Expected behavior

`dockerTools.buildImage` should not prematurely remove rootfs diffs that need to be unpacked more than once. Both examples provided should successfully build.

### Notify maintainers

@roberth 
@LnL7 

### Metadata

```console
albatross@cubeputer ~> nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.7-xanmod1, NixOS, 22.11 (Raccoon), 22.11.2203.285b3ff0660`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.1`
 - channels(root): `"nixos-22.11"`
 - channels(albatross): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/214434
