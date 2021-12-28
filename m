From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.blockdiag: 2.0.1 -> 3.0.0, python3Packages.{nw,act,seq}diag: 2.0.0 -> 3.0.0
Date: Tue, 28 Dec 2021 07:42:56 +0000
Message-ID: <152267.rc775767994@nixpkgs.nixlore.dev>
In-Reply-To: <152267.rc775278499@nixpkgs.nixlore.dev>
References: <152267@nixpkgs.nixlore.dev> <152267.rc775278499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152267#discussion_r775767994
X-GitHub-Login: bjornfor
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

I'm talking about "older" nixpkgs versions. I think of PR URLs like non-permalinks, that can break at any time. Anyway, I'm not blocking this but personally not approving either.
