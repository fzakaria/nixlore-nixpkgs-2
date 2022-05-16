From: "cheriimoya" <cheriimoya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/users-group: Add 'homeMode' option.
Date: Mon, 16 May 2022 10:29:02 +0000
Message-ID: <168168.rc873568813@nixpkgs.nixlore.dev>
In-Reply-To: <168168.rc871040556@nixpkgs.nixlore.dev>
References: <168168@nixpkgs.nixlore.dev> <168168.rc871040556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168168#discussion_r873568813
X-GitHub-Login: cheriimoya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/users-groups.nix b/nixos/modules/config/users-groups.nix
> @@ -139,6 +139,12 @@ let
>          description = "The user's home directory.";
>        };
>  
> +      homeMode = mkOption {
> +        type = types.strMatching "[0-7]{1,5}";

tbh i am not quite sure if `[0-7]{1,5}` actually makes sense. imho it should be `[0-7]{4}` and we add a leading zero as otherwise if i set `homeMode = "7";` it would result in the owner having no rights in his directory (which doesn't really make sense to me).
so the default would be "0700" and in the perl code would need to be changed [like the last line in this toy example](https://gist.github.com/cheriimoya/968c3806106b95814e66d1a0ec57b641)

what do you think?
