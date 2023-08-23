From: "bobrik" <bobrik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dpkg: fix glibc issue on darwin
Date: Wed, 23 Aug 2023 22:13:48 +0000
Message-ID: <250931.c1690714098@nixpkgs.nixlore.dev>
In-Reply-To: <250931@nixpkgs.nixlore.dev>
References: <250931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250931#issuecomment-1690714098
X-GitHub-Login: bobrik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From the build log of #249311:

* https://logs.ofborg.org/?key=nixos/nixpkgs.249311&attempt_id=f58c42ca-ea1c-4213-83dc-6b0945f8ba97

```
Cannot nix-instantiate `dpkg' because:
error:
       … while evaluating the attribute 'postPatch' of the derivation 'dpkg-1.21.22'
       at /private/var/lib/ofborg/checkout/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/macstadium-m1-44911207/pkgs/stdenv/generic/make-derivation.nix:300:7:
          299|     // (lib.optionalAttrs (attrs ? name || (attrs ? pname && attrs ? version)) {
          300|       name =
             |       ^
          301|         let
       … while evaluating the attribute 'handled'
       at /private/var/lib/ofborg/checkout/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/macstadium-m1-44911207/pkgs/stdenv/generic/check-meta.nix:447:7:
          446|       # or, alternatively, just output a warning message.
          447|       handled =
             |       ^
          448|         {
       … while evaluating the attribute 'no'
       at /private/var/lib/ofborg/checkout/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/macstadium-m1-44911207/pkgs/stdenv/generic/check-meta.nix:449:11:
          448|         {
          449|           no = handleEvalIssue { inherit meta attrs; } { inherit (validity) reason errormsg; };
             |           ^
          450|           warn = handleEvalWarning { inherit meta attrs; } { inherit (validity) reason errormsg; };
       … while evaluating call site
       at /private/var/lib/ofborg/checkout/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/macstadium-m1-44911207/pkgs/stdenv/generic/check-meta.nix:449:16:
          448|         {
          449|           no = handleEvalIssue { inherit meta attrs; } { inherit (validity) reason errormsg; };
             |                ^
          450|           warn = handleEvalWarning { inherit meta attrs; } { inherit (validity) reason errormsg; };
       … while calling 'handleEvalIssue'
       at /private/var/lib/ofborg/checkout/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/macstadium-m1-44911207/pkgs/stdenv/generic/check-meta.nix:226:38:
          225|
          226|   handleEvalIssue = { meta, attrs }: { reason , errormsg ? "" }:
             |                                      ^
          227|     let
       error: Package ‘glibc-nolibgcc-2.37-8’ in /private/var/lib/ofborg/checkout/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/macstadium-m1-44911207/pkgs/development/libraries/glibc/default.nix:174 is not available on the requested hostPlatform:
         hostPlatform.config = "aarch64-apple-darwin"
         package.meta.platforms = [
           "aarch64-linux"
           "armv5tel-linux"
           "armv6l-linux"
           "armv7a-linux"
           "armv7l-linux"
           "i686-linux"
           "loongarch64-linux"
           "m68k-linux"
           "microblaze-linux"
           "microblazeel-linux"
           "mips-linux"
           "mips64-linux"
           "mips64el-linux"
           "mipsel-linux"
           "powerpc64-linux"
           "powerpc64le-linux"
           "riscv32-linux"
           "riscv64-linux"
           "s390-linux"
           "s390x-linux"
           "x86_64-linux"
         ]
         package.meta.badPlatforms = [ ]
       , refusing to evaluate.
       a) To temporarily allow packages that are unsupported for this system, you can use an environment variable
          for a single invocation of the nix tools.
            $ export NIXPKGS_ALLOW_UNSUPPORTED_SYSTEM=1
        Note: For `nix shell`, `nix build`, `nix develop` or any other Nix 2.4+
        (Flake) command, `--impure` must be passed in order to read this
        environment variable.
       b) For `nixos-rebuild` you can set
         { nixpkgs.config.allowUnsupportedSystem = true; }
       in configuration.nix to override this.
       c) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
         { allowUnsupportedSystem = true; }
       to ~/.config/nixpkgs/config.nix.
Cannot nix-instantiate `dpkg.passthru.tests' because:
error: attribute 'tests' in selection path 'dpkg.passthru.tests' not found
```
