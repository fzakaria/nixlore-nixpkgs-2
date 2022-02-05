From: "pasqui23" <pasqui23@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/users: Fix type error
Date: Sat, 05 Feb 2022 21:47:05 +0000
Message-ID: <158281.rc800103342@nixpkgs.nixlore.dev>
In-Reply-To: <158281.patch.e3cfad0b9e26@nixpkgs.nixlore.dev>
References: <158281@nixpkgs.nixlore.dev> <158281.patch.e3cfad0b9e26@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158281#discussion_r800103342
X-GitHub-Login: pasqui23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/users-groups.nix b/nixos/modules/config/users-groups.nix
> @@ -635,9 +635,9 @@ in {
>               || cfg.passwordFile != null
>               || cfg.openssh.authorizedKeys.keys != []
>               || cfg.openssh.authorizedKeys.keyFiles != [])
> -          ) cfg.users) ++ [
> +          ) cfg.users ++ [

According to https://nixos.org/manual/nix/stable/expressions/language-operators.html concat has lower precedence than func application so this is correct
