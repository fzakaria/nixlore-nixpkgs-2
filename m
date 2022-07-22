From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Systemd stage 1 networkd
Date: Fri, 22 Jul 2022 09:29:51 +0000
Message-ID: <169116.rc927472306@nixpkgs.nixlore.dev>
In-Reply-To: <169116.patch.0698a1cf0439@nixpkgs.nixlore.dev>
References: <169116@nixpkgs.nixlore.dev> <169116.patch.0698a1cf0439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169116#discussion_r927472306
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/initrd-ssh.nix b/nixos/modules/system/boot/initrd-ssh.nix
> @@ -33,8 +35,9 @@ in
>      };
>  
>      shell = mkOption {
> -      type = types.str;
> -      default = "/bin/ash";
> +      type = types.nullOr types.str;
> +      default = null;
> +      defaultText = ''"/bin/ash"'';

```suggestion
      defaultText = "/bin/ash";
```
I don't think we want the quotes in the final string.
