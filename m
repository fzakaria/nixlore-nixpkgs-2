From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] Support external bootloader backends (RFC-0125)
Date: Wed, 25 May 2022 21:22:07 +0000
Message-ID: <172237.rc882126052@nixpkgs.nixlore.dev>
In-Reply-To: <172237.patch.ad6ea546b4da@nixpkgs.nixlore.dev>
References: <172237@nixpkgs.nixlore.dev> <172237.patch.ad6ea546b4da@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172237#discussion_r882126052
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/external/external.nix b/nixos/modules/system/boot/loader/external/external.nix
> @@ -0,0 +1,38 @@
> [...]
> +    };
> +  };
> +
> +  config = mkIf cfg.enable {
> +    boot.loader = {
> +      grub.enable = mkDefault false;
> +      systemd-boot.enable = mkDefault false;
> +      supportsInitrdSecrets = false;

```suggestion
      supportsInitrdSecrets = mkDefault false;
```
