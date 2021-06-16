From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mastodon-archive: init at 1.3.1
Date: Wed, 16 Jun 2021 11:10:20 +0000
Message-ID: <116181.rc652587132@nixpkgs.nixlore.dev>
In-Reply-To: <116181.rc652484458@nixpkgs.nixlore.dev>
References: <116181@nixpkgs.nixlore.dev> <116181.rc652484458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116181#discussion_r652587132
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mastodon-archive/default.nix b/pkgs/development/python-modules/mastodon-archive/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +    progress
> +  ];
> +
> +  meta = with lib; {
> +    description = "Utility for backing up your Mastodon content";
> +    homepage = "https://alexschroeder.ch/software/Mastodon_Archive";
> +    license = licenses.gpl3Plus;
> +    platforms = platforms.all;

> just roll back

Actually, please don't use `python3Packages.callPackage`, but pass `python3` as an argument, and put the expression in `pkgs/tools/backups` since it has no GUI.
