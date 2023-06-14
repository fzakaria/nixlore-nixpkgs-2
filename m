From: "linsui" <linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/dconf: support generating from attrs
Date: Wed, 14 Jun 2023 14:47:19 +0000
Message-ID: <234615.rc1229745052@nixpkgs.nixlore.dev>
In-Reply-To: <234615.rc1227414568@nixpkgs.nixlore.dev>
References: <234615@nixpkgs.nixlore.dev> <234615.rc1227414568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234615#discussion_r1229745052
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/dconf.nix b/nixos/modules/programs/dconf.nix
> @@ -1,55 +1,174 @@
> [...]
> +                description = lib.mdDoc ''
> +                  List of data sources for the profile. An element can be an attrset,
> +                  or the path of an already compiled database. Each element is converted
> +                  to a file-db.
> +
> +                  A key is searched from up to down and the first result takes the
> +                  priorit. If a lock for a particular key is installed then the
> +                  last locked key takes the priorit. This can be used to enforce

I try to adapt this part in https://wiki.gnome.org/Projects/dconf/SystemAdministrators

> You can actually think of the search for a dconf key as starting in the lowest database and checking for locked keys all the way to the top level database, stopping if it finds one. If no locked keys are found then dconf searches the user's database and then back down the profile again for unlocked keys. Stated another way, locks installed into databases lower in the profile take precedence over locks installed in higher databases.
