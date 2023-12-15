From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/users-groups: add user option to enable lingering
Date: Fri, 15 Dec 2023 21:28:41 +0000
Message-ID: <260248.rc1428504292@nixpkgs.nixlore.dev>
In-Reply-To: <260248.rc1359637530@nixpkgs.nixlore.dev>
References: <260248@nixpkgs.nixlore.dev> <260248.rc1359637530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260248#discussion_r1428504292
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

does this "break" (i'm using this term very lightly) my system if i remove a user? i'm thinking yes because the `update-lingering` activation script keeps failing on me - consider
```
$ sudo loginctl disable-linger someone-who-no-longer-exists                         nix-shell-env
Failed to look up user someone-who-no-longer-exists: No such process
```

my system works fine if i simply `rm` the offending file out of `/var/lib/systemd/linger`

cc @ToxicFrog @SuperSandro2000 @ambroisie
