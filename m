From: "NobbZ" <NobbZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] hledger-utils: init at 1.12.1 (also init so far unpackaged dependencies)
Date: Sat, 28 Jan 2023 21:28:58 +0000
Message-ID: <212407.rc1089816786@nixpkgs.nixlore.dev>
In-Reply-To: <212407.rc1089812171@nixpkgs.nixlore.dev>
References: <212407@nixpkgs.nixlore.dev> <212407.rc1089812171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212407#discussion_r1089816786
X-GitHub-Login: NobbZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/drawille/default.nix b/pkgs/development/python-modules/drawille/default.nix
> @@ -0,0 +1,19 @@
> [...]
> +buildPythonPackage rec {
> +  pname = "drawille";
> +  version = "0.1.0";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    hash = "sha256-t4nS8TWbEGKHibIbLfZZycPQxTiEzuJ7DYsa6Twi+8s=";
> +  };

The problem here:

Neither `drawille` nor `drawilleplot` have tags on the GH repos, therefore I can't know which commit is the actual release.

`drawille` seem to have some tests in the repo, but not in the pypi release.
`drawilleplot` doesn't have tests at all.

I will therefore leave both using `fetchPypi` and then set up the import check.
