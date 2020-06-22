From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/users-groups: do not check validity of special hashes
Date: Mon, 22 Jun 2020 17:37:12 +0000
Message-ID: <91238.rc443721352@nixpkgs.nixlore.dev>
In-Reply-To: <91238.patch.c37347af7eaa@nixpkgs.nixlore.dev>
References: <91238@nixpkgs.nixlore.dev> <91238.patch.c37347af7eaa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91238#discussion_r443721352
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/users-groups.nix b/nixos/modules/config/users-groups.nix
> @@ -588,7 +593,7 @@ in {
>               || cfg.group == "wheel"
>               || elem "wheel" cfg.extraGroups)
>              &&
> -            ((cfg.hashedPassword != null && cfg.hashedPassword != "!")
> +            (cfg.hashedPassword != null

I’m super uncomfortable with this line, somebody else will have to confirm that it’s valid.
