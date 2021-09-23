From: "matrss" <matrss@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] eccodes: 2.12.5 -> 2.23.0
Date: Thu, 23 Sep 2021 14:46:05 +0000
Message-ID: <138706.rc714872685@nixpkgs.nixlore.dev>
In-Reply-To: <138706.rc714845166@nixpkgs.nixlore.dev>
References: <138706@nixpkgs.nixlore.dev> <138706.rc714845166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138706#discussion_r714872685
X-GitHub-Login: matrss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/eccodes/default.nix b/pkgs/development/libraries/eccodes/default.nix
> @@ -1,39 +1,52 @@
> [...]
> +, pythonPackages
>  , enablePosixThreads ? false
> -, enableOpenMPThreads ? false}:
> +, enableOpenMPThreads ? false
> +}:
> +
>  with lib;
>  stdenv.mkDerivation rec {

It's actually used in `meta` and for `optionals` in `propagatedBuildInputs`, I made the `optionals` explicit and added `with lib;` to meta as seems to be common practice in other packages.
