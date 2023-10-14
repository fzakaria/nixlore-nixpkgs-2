From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/users-groups: add user option to enable lingering
Date: Sat, 14 Oct 2023 20:25:20 +0000
Message-ID: <260248.rc1359637530@nixpkgs.nixlore.dev>
In-Reply-To: <260248.patch.e648d4646589@nixpkgs.nixlore.dev>
References: <260248@nixpkgs.nixlore.dev> <260248.patch.e648d4646589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260248#discussion_r1359637530
X-GitHub-Login: SuperSandro2000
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

~~This wouldn't deactivate lingering for a user after it is was enabled and disabled again, right? It would just flip lingering for all users that have it enabled.~~

Edit: I didn't immediately catch the comm usage here which reveals another problem: Now we deactivate any lingering for any user that has it manually configured and there is no way to deactivate this. This breaks at least one of my systems which I would need to switch to this setting. Since there is no release not for this change, normally it would went unnoticed. 

I think we can only enforce this when users cannot be manually changed, so we would need to rely on users.mutableUsers
