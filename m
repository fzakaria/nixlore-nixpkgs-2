From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clisp: 2.49 -> 2.50pre2023-01-12; 2.50pre20171114 -> remove
Date: Sat, 10 Jun 2023 09:07:02 +0000
Message-ID: <236927.rc1225234625@nixpkgs.nixlore.dev>
In-Reply-To: <236927.rc1225224188@nixpkgs.nixlore.dev>
References: <236927@nixpkgs.nixlore.dev> <236927.rc1225224188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236927#discussion_r1225234625
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/clisp/default.nix b/pkgs/development/interpreters/clisp/default.nix
> @@ -74,35 +72,26 @@ stdenv.mkDerivation rec {
> [...]
>    meta = {
>      description = "ANSI Common Lisp Implementation";
>      homepage = "http://clisp.cons.org";
>      maintainers = lib.teams.lisp.members;
> -    platforms = lib.platforms.unix;
> -    # problems on Darwin: https://github.com/NixOS/nixpkgs/issues/20062
> -    broken = stdenv.hostPlatform.isDarwin || stdenv.hostPlatform.isAarch64;
> -    license = lib.licenses.gpl2;

That was not intentional. Thanks for spotting!
I changed it to `gpl2Plus` according to https://gitlab.com/gnu-clisp/clisp/-/blob/master/COPYRIGHT.
