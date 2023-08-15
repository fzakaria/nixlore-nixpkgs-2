From: "Mikilio" <Mikilio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: Cargo packages
Date: Tue, 15 Aug 2023 23:33:48 +0000
Message-ID: <249306.c1679760191@nixpkgs.nixlore.dev>
In-Reply-To: <249306@nixpkgs.nixlore.dev>
References: <249306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/249306#issuecomment-1679760191
X-GitHub-Login: Mikilio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

All errors usually have the same start:

```
error:
       … while calling the 'derivationStrict' builtin

         at //builtin/derivation.nix:9:12: (source not available)

       … while evaluating derivation 'windmill-1.100.1'
         whose name attribute is located at /nix/store/d42v5grfq77vr10r336kks0qjp0wij8d-source/pkgs/stdenv/generic/make-derivation.nix:300:7

       … while evaluating attribute 'cargoDeps' of derivation 'windmill-1.100.1'

         at /nix/store/d42v5grfq77vr10r336kks0qjp0wij8d-source/pkgs/build-support/rust/build-rust-package/default.nix:107:10:

          106| } // {
          107|   inherit buildAndTestSubdir cargoDeps;
             |          ^
          108|

       (stack trace truncated; use '--show-trace' to show the full trace)

       error: opening file '/nix/store/mkhxrm2j8sxg0a71s85bnz57ldbyxmcq-proc-macro-crate-1.3.1.drv': No such file or directory
```

As for my nixpkgs configuration and overlays here are the relevant files in my configuration:
- [overlays](https://github.com/Mikilio/dotfiles/blob/main/overlays/default.nix)
- [making _module.args.pkgs my legacyPackages output ](https://github.com/Mikilio/dotfiles/blob/db1faf67973a88c478799dbb02f637b653f5a781/flake.nix#L24C17-L24C17)
-  [setting nixpkgs.pkgs](https://github.com/Mikilio/dotfiles/blob/db1faf67973a88c478799dbb02f637b653f5a781/modules/core.nix#L27)
- [nix.conf](https://github.com/Mikilio/dotfiles/blob/main/modules/nix.nix)


EDIT: Additional Info (formatted for better readability)
```
nix-repl> pkgs.wezterm.drvAttrs
{ 
   NIX_LDFLAGS = "";
   PKG_CONFIG_ALLOW_CROSS = 0;
   __ignoreNulls = true;
   __structuredAttrs = false;
   args = [ ... ];
   buildAndTestSubdir = null;
   buildFeatures = [ ... ];
   buildInputs = [ ... ];
   builder = "/nix/store/ir0j7zqlw9dc49grmwplppc7gh0s40yf-bash-5.2-p15/bin/bash";
   cargoBuildFeatures = «repeated»;
   cargoBuildNoDefaultFeatures = false;
   cargoBuildType = "release";
   cargoCheckFeatures = «repeated»;
   cargoCheckNoDefaultFeatures = false;
   cargoCheckType = "release";
   cargoDeps = error: opening file '/nix/store/94i4s24lp31id1sdxyp7i2866yv7qr1m-time-0.3.23.drv': No such file or directory «derivation
nix-repl> 
```
