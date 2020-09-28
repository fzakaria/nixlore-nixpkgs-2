From: "ento" <ento@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] zerobin: update to v1.0.5
Date: Mon, 28 Sep 2020 10:31:11 +0000
Message-ID: <98734.rc495841683@nixpkgs.nixlore.dev>
In-Reply-To: <98734.patch.4c42246cf911@nixpkgs.nixlore.dev>
References: <98734@nixpkgs.nixlore.dev> <98734.patch.4c42246cf911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98734#discussion_r495841683
X-GitHub-Login: ento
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

Hmm, it seems like adding `glibcLocales` to `checkInputs` is a bit more customary in the code base:

```
$ git grep checkInputs | grep glibcLocale | wc -l
66
$ git grep LOCALE_ARCHIVE | wc -l              
45
```

Also, the "This PR does not cleanly list package outputs after merging" test failure is likely coming from the `${glibcLocales}` interpolation, as the error message in the logs says ["cannot coerce null to a string"](https://gist.github.com/GrahamcOfBorg/404709bde9555f52dc25cfac78bf3ace) and `glibcLocales` is defined as `null` when the host platform is not on glibc.

https://github.com/NixOS/nixpkgs/blob/27f084d817d6486ab0c2c23aff4305404646c2fa/pkgs/top-level/all-packages.nix#L12655

(sorry, didn't check this in my first review)
