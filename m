From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] revive: init at 1.2.1
Date: Wed, 29 Jun 2022 13:15:39 +0000
Message-ID: <176812.rc909618865@nixpkgs.nixlore.dev>
In-Reply-To: <176812.patch.1321d086fa38@nixpkgs.nixlore.dev>
References: <176812@nixpkgs.nixlore.dev> <176812.patch.1321d086fa38@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176812#discussion_r909618865
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/revive/default.nix b/pkgs/development/tools/revive/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +    rev = "v${version}";
> +    sha256 = "sha256-XBdid/Ze9g385dMup2Zo3RicL9k6NMjdBG6RMdsJn24=";
> +    # populate values that require us to use git. By doing this in postFetch we
> +    # can delete .git afterwards and maintain better reproducibility of the src.
> +    leaveDotGit = true;
> +    postFetch = ''
> +      git -C "$out" rev-parse HEAD > $out/COMMIT
> +      rm -rf "$out/.git"

I'm not sure why the example I adopted this from used `find` + `xargs` to delete. I imagine this will also be sufficient
