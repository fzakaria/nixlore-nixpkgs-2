From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mastodon-archive: init at 1.3.1
Date: Wed, 16 Jun 2021 10:30:26 +0000
Message-ID: <116181.rc652562041@nixpkgs.nixlore.dev>
In-Reply-To: <116181.rc652484458@nixpkgs.nixlore.dev>
References: <116181@nixpkgs.nixlore.dev> <116181.rc652484458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116181#discussion_r652562041
X-GitHub-Login: ju1m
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

@dotlambda, thanks for the review!
- Regarding tests, what is the point of setting `doCheck = false`? AFAIU it would silently skip any future tests instead of testing or warn us.
- Regarding `pythonPackages` that's what I had initialy done but [I was told](https://github.com/NixOS/nixpkgs/pull/116181#discussion_r650608760) to move it to a `<python-module>` and use `toPythonApplication`. Have I misunderstood something? Should I rollback?
- Regarding `python3Packages.mastodon-py`, I don't want anything in particular, I just rebased my initial work (changing `mastodonpy` to https://github.com/NixOS/nixpkgs/pull/126795 's `mastodon-py`). I'm no Python expert, so if I'm told the current packaging (using `fetchFromGitHub` instead of `fetchPypi` and without some `pytest-*` inputs) is better then I'll drop the commit.
