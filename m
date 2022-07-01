From: "maaslalani" <maaslalani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] revive: init at 1.2.1
Date: Fri, 01 Jul 2022 02:30:20 +0000
Message-ID: <176812.rc911568348@nixpkgs.nixlore.dev>
In-Reply-To: <176812.rc910697744@nixpkgs.nixlore.dev>
References: <176812@nixpkgs.nixlore.dev> <176812.rc910697744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176812#discussion_r911568348
X-GitHub-Login: maaslalani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/revive/default.nix b/pkgs/development/tools/revive/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "sha256-eQE0kkiDynVoPqldQD3cHCxC0Q94gSdkbMFy9y6Rqp4=";
> +    # populate values that require us to use git. By doing this in postFetch we
> +    # can delete .git afterwards and maintain better reproducibility of the src.
> +    leaveDotGit = true;
> +    postFetch = ''
> +      date -u '+%Y-%m-%d %H:%M UTC' > $out/DATE

👍 Fixed
