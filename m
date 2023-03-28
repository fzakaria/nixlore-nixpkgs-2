From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/iso-image: prepend to ISO menu labels
Date: Tue, 28 Mar 2023 19:10:24 +0000
Message-ID: <223610.rc1151050459@nixpkgs.nixlore.dev>
In-Reply-To: <223610.patch.afdf7705ade5@nixpkgs.nixlore.dev>
References: <223610@nixpkgs.nixlore.dev> <223610.patch.afdf7705ade5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223610#discussion_r1151050459
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/cd-dvd/iso-image.nix b/nixos/modules/installer/cd-dvd/iso-image.nix
> @@ -615,6 +615,18 @@ in
>        '';
>      };
>  
> +    isoImage.prependToMenuLabel = mkOption {
> +      default = " Installer";

```suggestion
      default = "";
```
per your own docs this would otherwise result in labels like `InstallerNixOS [...] Installer`. this seems unwise.
