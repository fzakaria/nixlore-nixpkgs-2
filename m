From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pupnp: Open enableReuseAddr configure option
Date: Sun, 27 Dec 2020 19:25:04 +0000
Message-ID: <93099.rc549154622@nixpkgs.nixlore.dev>
In-Reply-To: <93099.rc532137331@nixpkgs.nixlore.dev>
References: <93099@nixpkgs.nixlore.dev> <93099.rc532137331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93099#discussion_r549154622
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/pupnp/default.nix b/pkgs/development/libraries/pupnp/default.nix
> @@ -1,6 +1,8 @@
> -{ fetchFromGitHub, stdenv, autoreconfHook, pkg-config }:
> +{ fetchFromGitHub, stdenv, autoreconfHook, pkg-config
> +, enableReuseAddr ? false }:
>  
> -stdenv.mkDerivation rec {
> +with stdenv;

with should be applied to the smallest scope possible.
