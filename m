From: "doodead" <doodead@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/users-groups: add user option to enable lingering
Date: Thu, 16 Nov 2023 16:27:47 +0000
Message-ID: <260248.rc1396001256@nixpkgs.nixlore.dev>
In-Reply-To: <260248.rc1359637530@nixpkgs.nixlore.dev>
References: <260248@nixpkgs.nixlore.dev> <260248.rc1359637530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260248#discussion_r1396001256
X-GitHub-Login: doodead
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

Sorry, I'm just a random person that followed the issue where this commit was first introduced, and I may be missing a bunch of things here, but wouldn't relying on mutableUsers in turn break the ability of setting this through configuration.nix for users that aren't mutable?
