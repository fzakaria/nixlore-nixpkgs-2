From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/filesystems: don't allow mountpoints with trailing slash
Date: Fri, 14 Aug 2020 07:33:16 +0000
Message-ID: <95406.rc470458860@nixpkgs.nixlore.dev>
In-Reply-To: <95406.patch.76360c005fbc@nixpkgs.nixlore.dev>
References: <95406@nixpkgs.nixlore.dev> <95406.patch.76360c005fbc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95406#discussion_r470458860
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/filesystems.nix b/nixos/modules/tasks/filesystems.nix
> @@ -28,10 +29,10 @@ let
> [...]
>  
>      options = {
> -
>        mountPoint = mkOption {
>          example = "/mnt/usb";
> -        type = nonEmptyStr;
> +        type = addCheckDesc "non-empty without trailing slash" types.str
> +          (s: isNonEmpty s && (builtins.match "(/|/.*[^/])" s) != null);

`(builtins.match ".*/" s) == null`?
