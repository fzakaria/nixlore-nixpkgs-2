From: "elohmeier" <elohmeier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] writers.makePythonWriter: disable flake8 checks for Python 2
Date: Sun, 05 Dec 2021 09:00:55 +0000
Message-ID: <148403.rc762531499@nixpkgs.nixlore.dev>
In-Reply-To: <148403.rc762471547@nixpkgs.nixlore.dev>
References: <148403@nixpkgs.nixlore.dev> <148403.rc762471547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148403#discussion_r762531499
X-GitHub-Login: elohmeier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/writers/default.nix b/pkgs/build-support/writers/default.nix
> @@ -240,9 +240,9 @@ rec {
>        then "${python}/bin/python"
>        else "${python.withPackages (ps: libraries)}/bin/python"
>      ;
> -    check = writeDash "python2check.sh" ''
> +    check = if python.isPy3k then writeDash "python2check.sh" ''

Thanks, updated.
