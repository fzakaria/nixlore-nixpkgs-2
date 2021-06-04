From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.backports-zoneinfo: patch in zoneinfo and enable tests
Date: Fri, 04 Jun 2021 02:29:08 +0000
Message-ID: <125599.rc645247658@nixpkgs.nixlore.dev>
In-Reply-To: <125599.patch.647a0621ff34@nixpkgs.nixlore.dev>
References: <125599@nixpkgs.nixlore.dev> <125599.patch.647a0621ff34@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125599#discussion_r645247658
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/backports-zoneinfo/default.nix b/pkgs/development/python-modules/backports-zoneinfo/default.nix
> @@ -27,8 +40,14 @@ buildPythonPackage rec {
> [...]
> +  disabledTests = [
> +    # AssertionError: 'AEDT' != 'AEST'
> +    "test_folds_and_gaps"
> +    # backports.zoneinfo._common.ZoneInfoNotFoundError: 'No time zone found with key Eurasia/Badzone'
> +    "test_bad_keys"
> +    # AssertionError: 0 != 1 : (datetime.datetime(1917, 3, 25, 2, 0, 1, tzinfo=backports.zoneinfo.ZoneInfo(key='Australia/Sydney')), datetime.datetime(1917, 3, 24, 15, 0, tzinfo=datetime.timezone.utc))
> +    "test_folds_from_utc"
> +  ];

I honestly assume these tests fail since tzdata was updated since they were written.

AEDT is Australian Eastern Daylight Time
AEST is Australian Eastern Standard Time

and now we have an AssertionError in a comparsion with Australia/Sidney.
