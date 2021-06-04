From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.backports-zoneinfo: patch in zoneinfo and enable tests
Date: Fri, 04 Jun 2021 02:29:48 +0000
Message-ID: <125599.rc645247845@nixpkgs.nixlore.dev>
In-Reply-To: <125599.patch.647a0621ff34@nixpkgs.nixlore.dev>
References: <125599@nixpkgs.nixlore.dev> <125599.patch.647a0621ff34@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125599#discussion_r645247845
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/backports-zoneinfo/default.nix b/pkgs/development/python-modules/backports-zoneinfo/default.nix
> @@ -27,8 +40,14 @@ buildPythonPackage rec {
> [...]
>  
> -  # unfortunately /etc/zoneinfo doesn't exist in sandbox, and many tests fail
> -  doCheck = false;
> +  disabledTests = [
> +    # AssertionError: 'AEDT' != 'AEST'
> +    "test_folds_and_gaps"
> +    # backports.zoneinfo._common.ZoneInfoNotFoundError: 'No time zone found with key Eurasia/Badzone'
> +    "test_bad_keys"

This one is harder to explain away, should be xfail, but isn't. Something is off here, but I don't see the need to debug this further.
