From: "m4dc4p" <m4dc4p@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Imposssible to set `SOURCE_DATE_EPOCH` prior to building docker layers
Date: Wed, 26 Oct 2022 17:44:40 +0000
Message-ID: <197947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/197947
X-GitHub-Login: m4dc4p
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

When building a docker image, the code clearly intends to set the modified date on all files in the container to `SOURCE_DATE_EPOCH`. However, unpacking the container built shows that the modified date is instead always set to Jan 1, 1980 (nix's default date). There is no way to set `SOURCE_DATE_EPOCH` before the files are packaged into the container.

### Steps To Reproduce
Use the nix expression below to build `hello-container`:
```
let
  nixpkgs = builtins.fetchTarball {
    url    = "https://github.com/NixOS/nixpkgs/archive/cd787f111ba1ec043b2a1f871ca74beebb52fa6d.tar.gz"; # release-22.05
    sha256 = "1ad6rvqh0n16m9vnrg06dw2aszh5d6j5nb701mrgiw0rahr038mv";
  };
  pkgs = import nixpkgs {};
  image = (pkgs.dockerTools.buildImage {
    name = "hello-container";
    contents = [ pkgs.hello ];
  }).overrideAttrs (o: {
    buildInputs = [ pkgs.coreutils ] ++ o.buildInputs or [ ];
    preBuild = ''
      export SOURCE_DATE_EPOCH=$(date +%s -d "Jan 1 1990 12:00AM UTC") 
      echo SOURCE_DATE_EPOCH: $SOURCE_DATE_EPOCH
    '' + o.preBuild or "";
  });
in {
  inherit
    image;
}
```
Notice that the `SOURCE_DATE_EPOCH: ...` message is never echoed during the build process. Likewise, unzipping the docker image created and looking at the files in `layer.tar` will show that the modified time for all files is still Jan 1, 1980, as below:

1. Extract `layer.tar` from the image produced:
```
$ nix build --print-out-paths --file ./docker-test.nix
< some output path>
$ tar tzf <some output path>
./
8531ef11ffa299d2e01e118b3b7422c626baaae018b8aad5ad98be422050d6f4/
8531ef11ffa299d2e01e118b3b7422c626baaae018b8aad5ad98be422050d6f4/VERSION
8531ef11ffa299d2e01e118b3b7422c626baaae018b8aad5ad98be422050d6f4/json
8531ef11ffa299d2e01e118b3b7422c626baaae018b8aad5ad98be422050d6f4/layer.tar
b1ab81b45b2db609e706bb5ceb2bc4a37cc00da0162b8c42812b757ce50030a5.json
manifest.json
repositories
```
2. Now, extract `./bin/hello` from `layer.tar`
```
$ tar xf 8531ef11ffa299d2e01e118b3b7422c626baaae018b8aad5ad98be422050d6f4/layer.tar ./bin/hello
```
3. Looking at the modified date on `./bin/hello` shows it is still Jan 1, 1980 (UTC):
```
$ ls -la ./bin
-r-xr-xr-x   1 ... staff 35812 Dec 31  1979 hello
...
```
The source code for `mkPureLayer` in `build-support/docker/default.nix`  clearly tries to respect `SOURCE_DATE_EPOCH` (https://github.com/NixOS/nixpkgs/blob/release-22.05/pkgs/build-support/docker/default.nix#L371), but I couldn't find a way to set that value before the derivation is built.

### Expected behavior
In the above, I would expect the date on `./bin/hello` to be Jan 1, 1990, but instead it is Jan 1, 1980.

I should be able to modify `SOURCE_DATE_EPOCH` before any layers are created, and that date should be used when creating the tar files that make up the container.

### Additional context

The `extraCommands` argument almost gets what you need, as it is evaluated before `layer.tar` is created (https://github.com/NixOS/nixpkgs/blob/release-22.05/pkgs/build-support/docker/default.nix#L364). Unfortunately, it's evaluated in child shell so it's impossible to modify `SOURCE_DATE_EPOCH` there.

I found this behavior while trying to workaround the issue I reported at https://github.com/NixOS/nixpkgs/issues/196804.

### Notify maintainers
@roberth
@zowoq
@SuperSandro2000
@adrian-gierakowski

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-darwin"`
 - host os: `Darwin 21.6.0, macOS 10.16`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.10.3`
 - channels(...): `"home-manager-22.05.tar.gz, nixpkgs, nixpkgs-21.11-darwin-21.11-darwin"`
 - nixpkgs: `/.../.nix-defexpr/channels/nixpkgs
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/197947
