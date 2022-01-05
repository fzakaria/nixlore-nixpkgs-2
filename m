From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Staging next 2021-12-25
Date: Wed, 05 Jan 2022 15:16:11 +0000
Message-ID: <152145.rc778901474@nixpkgs.nixlore.dev>
In-Reply-To: <152145@nixpkgs.nixlore.dev>
References: <152145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152145#discussion_r778901474
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/subunit/default.nix b/pkgs/development/python-modules/subunit/default.nix
> @@ -24,7 +24,7 @@ buildPythonPackage {
>    checkInputs = [ testscenarios hypothesis fixtures pytest ];
>  
>    # requires unittest2, which no longer supported in 3.10
> -  doCheck = pythonOlder "3.10";
> +  doCheck = pythonAtLeast "3.10";

This change looks odd and mismatches the comment that was previously added. Now we don't run tests on anything older than 3.10?!
