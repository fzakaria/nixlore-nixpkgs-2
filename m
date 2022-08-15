From: "al3xtjames" <al3xtjames@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Building container from large base image leads to OOM in VM
Date: Mon, 15 Aug 2022 05:29:46 +0000
Message-ID: <186752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/186752
X-GitHub-Login: al3xtjames
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

When trying to build a container using another image as a base. This image is intended for running Windows GUI apps with WINE, so it is somewhat large. The VM runs out of memory while unpacking the base image:

```
building '/nix/store/x9m2h4nfwccy2l8vpyliwdwfiv8pl6lb-docker-layer-backblaze-personal-wine.drv'...
...
Unpacking base image...
Unpacking layer 9f54eef412758095c8079ac465d494a2872e02e90bf1fb5f12a1641c0d1bb78b.tar
Unpacking layer e7448aadf2569f519267088ed867f75e1cd5416d541c50a5b64447f6e206277e.tar
Unpacking layer e1b7484d07da566a2b486557590896a54c4bef8ec3a77f0c7f8478289923bee7.tar
Unpacking layer 069c11923d145a2c7dfe18d681fd11764ac4fa6e506946ef60ef4772701639ea.tar
Unpacking layer 9ba08b12273a77869a15e3b55df97ab99dcd4acf81924ea66b911fd58bf9acbc.tar
Unpacking layer 49d49aeb32d0aea922e42642b6376d37b4fb62ff0793898f4e92f6ad68e7931d.tar
Unpacking layer bfdf3d2f23feff18ac9a284bfb85046d58d3af045fd5396d19063da1ed1ffce1.tar
Unpacking layer 67bff774ddc5c596ce12d048f2f747f02ed7de2a455a9df90eb7bc65d8cd243f.tar
Unpacking layer 8b03673d58f6869bc6a7d46088947c0c980399afc99cc30a0bafeef6b2a1adc9.tar
Unpacking layer 95239d17141476b69b97272217e2059dd89cee02d120d76ed4f47d1c7c50fbaa.tar
Unpacking layer c8874ae73bde8fedd8ff6e532fb131b88cf137f1e8f34e3c380209d6e8414273.tar
Unpacking layer 9fb8b1764e858e7757a64afa86a5cbad66cc831ff0d9fd5656a6201a237dab99.tar
Unpacking layer 0a21efa230064ce75b2d060959bac5a9458670af1cb99a38c67df0dad31ebc15.tar
Unpacking layer 5971f579764950106ba018c9c26b8949c1a9f9199336c77cd5bbd5c689fc3361.tar
Unpacking layer e68380c60898c63d6b8dca1a86e26427a8bafbafe0514ba8465b7e83d6040590.tar
Unpacking layer 9855ece49084bcbe369d7ae7b0d9dfcacc6b82d1ec5ee6f44daedd9fee84eec3.tar
Unpacking layer d064f5074f748d0cc35691ad1f895a86a7c1e15b517f1514fc70df8c77b04772.tar
Unpacking layer d6e0d5ace231b2b489b02e0a72541b94cfbfdd1c1fa21733d98646fb026b552a.tar
Unpacking layer f0185f7286f59b46aea8c17d6e353a1fe6606afbc9582d9118e70d8c1591a2a0.tar
Unpacking layer ad2ab3810209f6205185960236d592b82acd45e5c17aae0f307df9ec03424e80.tar
Unpacking layer 41aea459e539496b32d9fb9e9eb9493e8c5004200c8fe497f9859a7d92940c4c.tar
Unpacking layer 5f70bf18a086007016e948b04aed3b82103a36bea41755b6cddfaf10ace3c6ef.tar
Unpacking layer 78f056175179113b4c13e547a2e60dfacfe50bcdaf5bb47e6b801c608b09be08.tar
Unpacking layer 9016bdd3a891fa5b50e44d3b5a03f66c242bc9687b37aede33e5b409c360d1ef.tar
/nix/store/xyksslzlz3m0grffb2qy4jqgg8k7pkvb-stdenv-linux/setup: line 1397: /nix/store/xp5z3k851fs7haqbcwqax1hh4pynzla9-coreutils-9.1/bin/mkdir: Cannot allocate memory
[   34.244646] reboot: Power down
error: builder for '/nix/store/x9m2h4nfwccy2l8vpyliwdwfiv8pl6lb-docker-layer-backblaze-personal-wine.drv' failed with exit code 126
```

Config snippet:

```nix
{ pkgs, ... }:

let
  backblazeImage = pkgs.dockerTools.pullImage {
    imageName = "tessypowder/backblaze-personal-wine";
    imageDigest = "sha256:f52c7e0ba2f65e34368f8b2ef7d8937601d56801f76c1d714e1fe65c2b088eab";
    sha256 = "1dpiiivw11l48ijrnzb8ngj474an8y0lpy052zqgji2xrahf13ql";
  };
in {
  virtualisation.oci-containers.containers.backblaze-personal-wine = {
    image = "tessypowder/backblaze-personal-wine";
    imageFile = pkgs.dockerTools.buildImage {
      name = "backblaze-personal-wine";
      tag = "main";
      fromImage = backblazeImage;
      diskSize = 8192;
    };
  };
}
```

Is there some way to set `memSize` (like `diskSize`)? [512 MiB](https://github.com/NixOS/nixpkgs/blob/350fd0044447ae8712392c6b212a18bdf2433e71/pkgs/build-support/vm/default.nix#L311-L313) might not be enough for larger images like this one.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Import the config snippet in `configuration.nix`
2. Try to rebuild the system with `nixos-rebuild`

### Expected behavior
The container is successfully built.

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.59, NixOS, 22.11 (Raccoon), 22.11.20220813.e105167`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.10.3`
 - channels(root): `"nixos"`
 - channels(alex): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/186752
