From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/users-groups: add user option to enable lingering
Date: Mon, 26 Feb 2024 14:24:34 +0000
Message-ID: <260248.rc1502697653@nixpkgs.nixlore.dev>
In-Reply-To: <260248.rc1359637530@nixpkgs.nixlore.dev>
References: <260248@nixpkgs.nixlore.dev> <260248.rc1359637530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260248#discussion_r1502697653
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/users-groups.nix b/nixos/modules/config/users-groups.nix
> @@ -663,6 +677,20 @@ in {
> [...]
> +      lingeringUsers = map (u: u.name) (attrValues (flip filterAttrs cfg.users (n: u: u.linger)));
> +      lingeringUsersFile = builtins.toFile "lingering-users"
> +        (concatStrings (map (s: "${s}\n")
> +          (sort (a: b: a < b) lingeringUsers)));  # this sorting is important for `comm` to work correctly
> +    in stringAfter [ "users" ] ''
> +      if [ -e ${lingerDir} ] ; then
> +        cd ${lingerDir}
> +        ls ${lingerDir} | sort | comm -3 -1 ${lingeringUsersFile} - | xargs -r ${pkgs.systemd}/bin/loginctl disable-linger

as mentioned in https://github.com/NixOS/nixpkgs/issues/283769#issuecomment-1964266115 i'm considering reverting this PR - would anyone care to comment before i do that?
