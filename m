From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.{muscima, mung, omrdatasettools}: init
Date: Fri, 23 Apr 2021 22:45:54 +0000
Message-ID: <120472.rc619529912@nixpkgs.nixlore.dev>
In-Reply-To: <120472.patch.ed68fa60fba4@nixpkgs.nixlore.dev>
References: <120472@nixpkgs.nixlore.dev> <120472.patch.ed68fa60fba4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120472#discussion_r619529912
X-GitHub-Login: mweinelt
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

https://github.com/OMR-Research/mung/blob/8fc816177e15889bd397eb20725441dbe21b8620/setup.py#L53-L62

The upstream defines these scripts as entrypoints, so they are meant to be there. What's the harm?
