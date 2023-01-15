From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: systemd: add systemd.user.tmpfiles.rules, systemd.user.tmpfiles.users.<name>.rules
Date: Sun, 15 Jan 2023 10:47:13 +0000
Message-ID: <207468.rc1070557389@nixpkgs.nixlore.dev>
In-Reply-To: <207468.patch.34ad8447c3d8@nixpkgs.nixlore.dev>
References: <207468@nixpkgs.nixlore.dev> <207468.patch.34ad8447c3d8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207468#discussion_r1070557389
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/systemd/user.nix b/nixos/modules/system/boot/systemd/user.nix
> @@ -93,6 +107,42 @@ in {
> [...]
>  
> +    systemd.user.tmpfiles = {
> +      rules = mkOption {
> +        type = types.listOf types.str;
> +        default = [];
> +        example = [ "D %C - - - 7d" ];
> +        description = lib.mdDoc ''
> +          User rules for creation, deletion and cleaning of volatile and

```suggestion
          (Global) user rules for creation, deletion and cleaning of volatile and
```
