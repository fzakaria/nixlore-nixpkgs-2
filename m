From: "ento" <ento@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] zerobin: update to v1.0.5
Date: Sat, 26 Sep 2020 22:28:35 +0000
Message-ID: <98734.rc495501661@nixpkgs.nixlore.dev>
In-Reply-To: <98734.patch.4c42246cf911@nixpkgs.nixlore.dev>
References: <98734@nixpkgs.nixlore.dev> <98734.patch.4c42246cf911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98734#discussion_r495501661
X-GitHub-Login: ento
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/beaker/default.nix b/pkgs/development/python-modules/beaker/default.nix
> @@ -62,10 +62,12 @@ buildPythonPackage rec {
> [...]
>    # it currently fails on darwin.
>    # Please see issue https://github.com/bbangert/beaker/issues/166
> +  # Also disable test failing with locale.Error: unsupported locale setting
>    checkPhase = ''
>      nosetests \
>        -e ".*test_ext_.*" \
>        -e "test_upgrade" \
> +      -e "test_cookie_expires_different_locale" \

🤔 I was able to make this test pass by pointing to `glibcLocales` in the check phase, but I suppose that won't work for Windows - and I'm not sure if there's a way to make it pass in Windows.

```sh
export LOCALE_ARCHIVE="${glibcLocales}/lib/locale/locale-archive";
```

Perhaps it can be ignored conditionally with `stdenv.lib.optionalString (!stdenv.isLinux) ''-e "test_cookie_expires_different_locale"''`
