From: "evenbrenden" <evenbrenden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sof-firmware: 1.7 -> 1.8
Date: Fri, 23 Jul 2021 16:12:01 +0000
Message-ID: <130884.rc675680627@nixpkgs.nixlore.dev>
In-Reply-To: <130884.rc674536174@nixpkgs.nixlore.dev>
References: <130884@nixpkgs.nixlore.dev> <130884.rc674536174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130884#discussion_r675680627
X-GitHub-Login: evenbrenden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/firmware/sof-firmware/default.nix b/pkgs/os-specific/linux/firmware/sof-firmware/default.nix
> @@ -3,18 +3,19 @@
> [...]
> -    sha256 = "sha256-Z0Z4HLsIIuW8E1kFNhAECmzj1HkJVfbEw13B8V7PZLk=";
> +    sha256 = "sha256-NPbzDXZoZVWriV3klemX59ACnAlb357A5V/GbmzshyA=";
>    };
>  
>    dontFixup = true; # binaries must not be stripped or patchelfed
>  
>    installPhase = ''
> +    cd v${version}.x

The script was introduced in 1.7. As stated in the README:

> You don't have to use install.sh, you can use any recursive copy of your preference. This is all what install.sh does

Having said that, we might as well use it? This seems to work:
```
      installPhase = ''    
        mkdir -p $out/lib/firmware/intel/    
        mkdir -p $out/bin/    
        export FW_DEST=$out/lib/firmware/intel    
        export TOOLS_DEST=$out/bin    
        ./install.sh v1.8.x/v1.8    
      '';
```
The script installs some additional tools, not sure what they're for. We'll need a fixup phase that strips and patches these, but not the SOF binaries.
