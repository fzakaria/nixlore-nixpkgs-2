From: "yl3dy" <yl3dy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.einops: fixed tests
Date: Tue, 04 Jan 2022 23:28:50 +0000
Message-ID: <152291.rc778454155@nixpkgs.nixlore.dev>
In-Reply-To: <152291.rc775526269@nixpkgs.nixlore.dev>
References: <152291@nixpkgs.nixlore.dev> <152291.rc775526269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152291#discussion_r778454155
X-GitHub-Login: yl3dy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/einops/default.nix b/pkgs/development/python-modules/einops/default.nix
> @@ -43,8 +43,15 @@ buildPythonPackage rec {
> [...]
> +    export home_backup=$HOME
> +    export HOME=$(mktemp -d)
> +
>      nosetests -v -w tests
> +
> +    rm -rf $HOME
> +    export HOME=$home_backup
> +    unset home_backup

> Many packages set HOME in the checkPhase and I'm not sure I've ever seen any bother setting it back.

It was more of a precaution, so removed that.

> Also, completely replaced checkPhases could do with runHook preCheck and runHook postCheck and the beginning and end respectively.

Added, thanks a lot for the suggestion!
