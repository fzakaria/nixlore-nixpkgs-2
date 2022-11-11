From: "ck3mp3r" <ck3mp3r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: dockerTools buildImage and streamLayeredImage ignores architecture in config
Date: Fri, 11 Nov 2022 17:14:16 +0000
Message-ID: <200725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/200725
X-GitHub-Login: ck3mp3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When building multi architecture images without the need to cross compile
the architecture parameter is ignored.

The following lines explain why:
https://github.com/NixOS/nixpkgs/blob/97f6e8b3e63837ebd54e5401c1be2a3ba4d44638/pkgs/build-support/docker/default.nix#L76
https://github.com/NixOS/nixpkgs/blob/97f6e8b3e63837ebd54e5401c1be2a3ba4d44638/pkgs/build-support/docker/default.nix#L549
https://github.com/NixOS/nixpkgs/blob/97f6e8b3e63837ebd54e5401c1be2a3ba4d44638/pkgs/build-support/docker/default.nix#L868

Allow users to override the target architecture as is already done in https://github.com/NixOS/nixpkgs/blob/97f6e8b3e63837ebd54e5401c1be2a3ba4d44638/pkgs/build-support/docker/default.nix#L103
or actually allow for the override to be passed in via the config settings e.g:
```
pkgs.dockerTools.buildImage {
        name = "test";
        tag = "latest";
        config = {
          Cmd = [
            "${pkgs.bash}/bin/bash"
          ];
          Architecture = "amd64";
        };
      };
```

Edit: implemented in #201902 as follows:
```
pkgs.dockerTools.buildImage {
        name = "test";
        tag = "latest";
        config = {
          Cmd = [
            "${pkgs.bash}/bin/bash"
          ];
        };
        architecture = "amd64";
      };
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/200725
