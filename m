From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/filesystems: don't allow mountpoints with trailing slash
Date: Fri, 14 Aug 2020 07:32:26 +0000
Message-ID: <95406.rc470458498@nixpkgs.nixlore.dev>
In-Reply-To: <95406.patch.76360c005fbc@nixpkgs.nixlore.dev>
References: <95406@nixpkgs.nixlore.dev> <95406.patch.76360c005fbc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95406#discussion_r470458498
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/filesystems.nix b/nixos/modules/tasks/filesystems.nix
> @@ -7,8 +7,9 @@ let
>  
>    addCheckDesc = desc: elemType: check: types.addCheck elemType check
>      // { description = "${elemType.description} (with check: ${desc})"; };
> -  nonEmptyStr = addCheckDesc "non-empty" types.str
> -    (x: x != "" && ! (all (c: c == " " || c == "\t") (stringToCharacters x)));
> +
> +  isNonEmpty = s: (builtins.match ".*[^ \t]+.*" s) != null;

`(builtins.match "[ \t\n]*" s) == null` seems simpler, while we're at it (and covers newlines)
