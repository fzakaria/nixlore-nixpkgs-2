From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Pipewire 0.3.80
Date: Mon, 18 Sep 2023 07:12:29 +0000
Message-ID: <255104.c1722862313@nixpkgs.nixlore.dev>
In-Reply-To: <255104@nixpkgs.nixlore.dev>
References: <255104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255104#issuecomment-1722862313
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

d3f95211ad0ebe92af43362ee450ad0c9748e943 `pipewire: 0.3.79 -> 0.3.80` added a dependency not supported on `x86_32` and broke `wine` eval in `staging`:

```
$ nix build --no-link -f. wine
error:
       … while calling the 'derivationStrict' builtin

         at /builtin/derivation.nix:9:12: (source not available)

       … while evaluating derivation 'wine-8.0.2'
         whose name attribute is located at /mnt/archive/big/git/nixpkgs-staging/pkgs/stdenv/generic/make-derivation.nix:300:7

       … while evaluating attribute 'NIX_LDFLAGS' of derivation 'wine-8.0.2'

         at /mnt/archive/big/git/nixpkgs-staging/pkgs/applications/emulators/wine/base.nix:135:3:

          134|   # LD_LIBRARY_PATH.
          135|   NIX_LDFLAGS = toString (map (path: "-rpath " + path) (
             |   ^
          136|       map (x: "${lib.getLib x}/lib") ([ stdenv.cc.cc ] ++ buildInputs)

       (stack trace truncated; use '--show-trace' to show the full trace)

       error: Package ‘webrtc-audio-processing-1.3’ in /mnt/archive/big/git/nixpkgs-staging/pkgs/development/libraries/webrtc-audio-processing/default.nix:35 is marked as broken, refusing to evaluate.

       a) To temporarily allow broken packages, you can use an environment variable
          for a single invocation of the nix tools.

            $ export NIXPKGS_ALLOW_BROKEN=1

        Note: For `nix shell`, `nix build`, `nix develop` or any other Nix 2.4+
        (Flake) command, `--impure` must be passed in order to read this
        environment variable.

       b) For `nixos-rebuild` you can set
         { nixpkgs.config.allowBroken = true; }
       in configuration.nix to override this.

       c) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
         { allowBroken = true; }
       to ~/.config/nixpkgs/config.nix.
```
