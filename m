From: "maaslalani" <maaslalani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] revive: init at 1.2.1
Date: Mon, 27 Jun 2022 22:45:24 +0000
Message-ID: <176812.rc907858818@nixpkgs.nixlore.dev>
In-Reply-To: <176812.rc907509284@nixpkgs.nixlore.dev>
References: <176812@nixpkgs.nixlore.dev> <176812.rc907509284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176812#discussion_r907858818
X-GitHub-Login: maaslalani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/revive/default.nix b/pkgs/development/tools/revive/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +    sha256 = "sha256-0kHO5/vZ+EfkeJ+BtA7N9mLwU0BFp1xfGv5ZuQByfzY=";
> +    # populate values that require us to use git. By doing this in postFetch we
> +    # can delete .git afterwards and maintain better reproducibility of the src.
> +    leaveDotGit = true;
> +    postFetch = ''
> +      git rev-parse HEAD > $out/COMMIT
> +      # 0000-00-00T00:00:00Z
> +      date -u -d "@$(git log -1 --pretty=%ct)" "+%Y-%m-%dT%H:%M:%SZ" > $out/SOURCE_DATE_EPOCH

Hey @06kellyjac, I have tried many methods of escaping the spaces but the `ldflags` was causing issues when building. I think the date format in the latest commit should be okay (it replaces the spaces with `T` and `Z` so that there are no spaces).
Do you know of a way to escape the spaces when building?
