From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.{muscima, mung, omrdatasettools}: init
Date: Sat, 24 Apr 2021 13:24:25 +0000
Message-ID: <120472.rc619658929@nixpkgs.nixlore.dev>
In-Reply-To: <120472.rc619529912@nixpkgs.nixlore.dev>
References: <120472@nixpkgs.nixlore.dev> <120472.rc619529912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120472#discussion_r619658929
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mung/default.nix b/pkgs/development/python-modules/mung/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +
> +  checkPhase = ''
> +    pytest test/
> +  '';
> +
> +  # The scripts in there don't look like they were meant to be packaged
> +  removeBin = ''
> +    rm -r $out/bin

Well, `mung` and `muscima` scripts have some file names in common, so they'll collide in a shared environment. How to best deal with this?
