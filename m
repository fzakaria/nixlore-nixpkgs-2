From: "rgrunbla" <rgrunbla@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Documentation Issue: How to rebuild a kernel with a custom kernel config
Date: Wed, 22 Jun 2022 09:53:57 +0000
Message-ID: <178476.c1162893090@nixpkgs.nixlore.dev>
In-Reply-To: <178476@nixpkgs.nixlore.dev>
References: <178476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/178476#issuecomment-1162893090
X-GitHub-Login: rgrunbla
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So how am I supposed to use the linuxPackages_custom_tinyconfig_kernel definiton to build my own kernel ? Because if I do a 

```
      custom-kernel =
        let
          base = pkgs.linuxPackages.kernel;
          tinyLinuxPackages = pkgs.linuxKernel.customPackage {
            inherit (base) version src;
            allowImportFromDerivation = false;
            configfile = pkgs.linuxConfig {
              makeTarget = "tinyconfig";
              src = base.src;
            };
          };
        in
        tinyLinuxPackages.kernel;
```

in an overlay, I still get errors like this:

```
error: attribute 'extend' missing

       at /nix/store/1554bc8x8qcppxl8g1airnz357fb7nhs-source/nixos/modules/system/boot/kernel.nix:40:31:

           39|       type = types.raw;
           40|       apply = kernelPackages: kernelPackages.extend (self: super: {
             |                               ^
           41|         kernel = super.kernel.override (originalArgs: {
(use '--show-trace' to show detailed location information)
```

I'm therefore asking, again: can someone show me how to rebuild a kernel with a custom kernel config, in a nixos system, *with* the context regarding how to do it (e.g. specifying if it's in an overlay, and so on).

Thanks
