From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.cvxpy: 1.1.13 -> 1.1.17, scs: 2.1.1 -> 3.0.0, python3Packages.scs: 2.1.1 -> 3.0.0
Date: Wed, 17 Nov 2021 21:53:08 +0000
Message-ID: <146434.rc751666355@nixpkgs.nixlore.dev>
In-Reply-To: <146434.patch.8b96a43bcbd4@nixpkgs.nixlore.dev>
References: <146434@nixpkgs.nixlore.dev> <146434.patch.8b96a43bcbd4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146434#discussion_r751666355
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/scs/default.nix b/pkgs/development/python-modules/scs/default.nix
> @@ -5,26 +5,22 @@
>  , lapack
>  , numpy
>  , scipy
> -, scs

I removed the scs dependency because the python package uses a different commit for the scs library (as a git submodule) than the official v3.0.0 tag. Otherwise, I would have to re-fetch/override the source. The official scs v3.0.0 tagged-source doesn't work in this package (fails test), needs the submodule's commit.
