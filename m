From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/swap: add options option
Date: Sat, 17 Jul 2021 11:15:05 +0000
Message-ID: <128032.rc671676540@nixpkgs.nixlore.dev>
In-Reply-To: <128032.patch.c971de97c414@nixpkgs.nixlore.dev>
References: <128032@nixpkgs.nixlore.dev> <128032.patch.c971de97c414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128032#discussion_r671676540
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/swap.nix b/nixos/modules/config/swap.nix
> @@ -5,6 +5,12 @@ with lib;
>  
>  let
>  
> +  # From modules/tasks/filesystems.nix
> +  addCheckDesc = desc: elemType: check: types.addCheck elemType check
> +  // { description = "${elemType.description} (with check: ${desc})"; };
> +  isNonEmpty = s: (builtins.match "[ \t\n]*" s) == null;
> +  nonEmptyStr = addCheckDesc "non-empty" types.str isNonEmpty;

Could you add `nonEmptyStr` to `lib/types.nix`? Please keep the `description` simple, like `"non-empty string"`. There's no need for it to be verbose and mechanical like that. Doing so also removes the need for `addCheckDesc`.
