From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.blockdiag: 2.0.1 -> 3.0.0, python3Packages.{nw,act,seq}diag: 2.0.0 -> 3.0.0
Date: Mon, 27 Dec 2021 22:29:13 +0000
Message-ID: <152267.rc775661697@nixpkgs.nixlore.dev>
In-Reply-To: <152267.rc775278499@nixpkgs.nixlore.dev>
References: <152267@nixpkgs.nixlore.dev> <152267.rc775278499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152267#discussion_r775661697
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/funcparserlib/default.nix b/pkgs/development/python-modules/funcparserlib/default.nix
> @@ -1,31 +1,52 @@
> [...]
>  
> -  # Tests are Python 2.x only judging from SyntaxError
> -  doCheck = !(isPy3k);
> +  patches = [
> +    # Support for poetry-core, https://github.com/vlasovskikh/funcparserlib/pull/73
> +    (fetchpatch {
> +      name = "support-poetry-core.patch";
> +      url = "https://github.com/vlasovskikh/funcparserlib/commit/61ed558fc146b7a30879919325dfa8aae77be556.patch";

> But it breaks building old versions.

The previous release (0.3.6) was made over 8 years ago and 1.0.0 will freeze that [API](https://github.com/vlasovskikh/funcparserlib/blob/master/docs/changes.md). This means that 0.3.6 doesn't have to be build. 

> Once upstream merges the pr, you can refer to the (merged) upstream commit.

It's common practice to point to commits and not to the commits which are part of the PR.
