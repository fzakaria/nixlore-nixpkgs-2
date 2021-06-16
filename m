From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mastodon-archive: init at 1.3.1
Date: Wed, 16 Jun 2021 11:08:49 +0000
Message-ID: <116181.rc652586160@nixpkgs.nixlore.dev>
In-Reply-To: <116181.rc652484458@nixpkgs.nixlore.dev>
References: <116181@nixpkgs.nixlore.dev> <116181.rc652484458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116181#discussion_r652586160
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

> * Have I misunderstood something? Should I rollback?

I think @jonringer mistakenly thought it was in `python-packages.nix`, just roll back.

> * Regarding tests, what is the point of setting `doCheck = false`? AFAIU it would silently skip any future tests instead of testing or warn us.

That is a disadvantage indeed, but not adding it might break automatic updates. Also, it's just a thing that we agreed to for all Python packages and we should be consistent.



> * Regarding `python3Packages.mastodon-py`

Having less `checkInputs` reduces the likelihood of breakage and I don't see a disadvantage of `fetchFromGitHub`. You can however add yourself as a maintainer if you want.
