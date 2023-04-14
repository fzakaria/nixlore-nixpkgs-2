From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gpgme: fix cross, drop python2
Date: Fri, 14 Apr 2023 14:56:03 +0000
Message-ID: <226123.rc1166941632@nixpkgs.nixlore.dev>
In-Reply-To: <226123.patch.08c78eaa64c0@nixpkgs.nixlore.dev>
References: <226123@nixpkgs.nixlore.dev> <226123.patch.08c78eaa64c0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226123#discussion_r1166941632
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gpgme/default.nix b/pkgs/development/libraries/gpgme/default.nix
> @@ -51,12 +50,16 @@ stdenv.mkDerivation rec {
>      pkg-config
>      texinfo
>    ] ++ lib.optionals pythonSupport [
> +    buildPackages.python3

That will be the wrong version in `python311Packages.gpgme`.
