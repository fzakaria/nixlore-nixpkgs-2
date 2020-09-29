From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] zerobin: update to v1.0.5
Date: Tue, 29 Sep 2020 10:29:56 +0000
Message-ID: <98734.rc496610947@nixpkgs.nixlore.dev>
In-Reply-To: <98734.rc495841683@nixpkgs.nixlore.dev>
References: <98734@nixpkgs.nixlore.dev> <98734.rc495841683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98734#discussion_r496610947
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/beaker/default.nix b/pkgs/development/python-modules/beaker/default.nix
> @@ -62,10 +64,13 @@ buildPythonPackage rec {
>    # Also disable a test in test_cache.py called "test_upgrade" because
>    # it currently fails on darwin.
>    # Please see issue https://github.com/bbangert/beaker/issues/166
> +  # Also disable test failing with locale.Error: unsupported locale setting
>    checkPhase = ''
> +    export LOCALE_ARCHIVE="${glibcLocales}/lib/locale/locale-archive";

@ento I've added `glibcLocales` into `checkInputs` as you suggested, thanks!
