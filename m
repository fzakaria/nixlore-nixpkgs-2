From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/plymouth: use bgrt theme
Date: Thu, 25 Feb 2021 20:13:45 +0000
Message-ID: <114000.rc583135014@nixpkgs.nixlore.dev>
In-Reply-To: <114000.patch.9e84dc00b007@nixpkgs.nixlore.dev>
References: <114000@nixpkgs.nixlore.dev> <114000.patch.9e84dc00b007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114000#discussion_r583135014
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/plymouth.nix b/nixos/modules/system/boot/plymouth.nix
> @@ -16,14 +15,37 @@ let
> [...]
>    };
>  
> +  plymouthLogos = pkgs.runCommand "plymouth-logos" { inherit (cfg) logo; } ''
> +    mkdir -p $out
> +
> +    # For themes that are compiled with PLYMOUTH_LOGO_FILE
> +    mkdir -p $out/etc/plymouth
> +    ln -s $logo $out/etc/plymouth/logo.png

Using Nix value directly is IMO clearer than passing it to environment as a middleman:

```suggestion
    ln -s "${cfg.logo}" "$out/etc/plymouth/logo.png"
```
