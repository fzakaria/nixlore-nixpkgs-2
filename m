From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.tokenizers: fix darwin build
Date: Mon, 29 Nov 2021 19:18:54 +0000
Message-ID: <147807.rc758664544@nixpkgs.nixlore.dev>
In-Reply-To: <147807.rc758663088@nixpkgs.nixlore.dev>
References: <147807@nixpkgs.nixlore.dev> <147807.rc758663088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147807#discussion_r758664544
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tokenizers/default.nix b/pkgs/development/python-modules/tokenizers/default.nix
> @@ -72,6 +74,10 @@ in buildPythonPackage rec {
>      rust.rustc
>    ]);
>  
> +  buildInputs = lib.optionals stdenv.isDarwin [

I would argue that it doesn't really save on complexity as there's implicit mental context needed to know that it's null.

Also, for other platforms (e.g. freebsd); I think the original patch is more aligned with the intended behavior.
