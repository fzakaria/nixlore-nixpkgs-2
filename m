From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/users-groups: do not check validity of special hashes
Date: Mon, 22 Jun 2020 17:34:10 +0000
Message-ID: <91238.rc443719747@nixpkgs.nixlore.dev>
In-Reply-To: <91238.patch.c37347af7eaa@nixpkgs.nixlore.dev>
References: <91238@nixpkgs.nixlore.dev> <91238.patch.c37347af7eaa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91238#discussion_r443719747
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/users-groups.nix b/nixos/modules/config/users-groups.nix
> @@ -406,6 +414,12 @@ in {
> [...]
>      (mkAliasOptionModule [ "users" "extraUsers" ] [ "users" "users" ])
>      (mkAliasOptionModule [ "users" "extraGroups" ] [ "users" "groups" ])
> +    (mkChangedOptionModule
> +      [ "security" "initialRootPassword" ]
> +      [ "users" "users" "root" "initialHashedPassword" ]
> +      (cfg: if cfg.security.initialHashedPassword == "!"
> +            then null
> +            else cfg.security.initialHashedPassword))

This means that the change is backwards-compatible with people setting `security.initialRootPassword`, right?
