From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.dbx: 0.4.1
Date: Fri, 11 Mar 2022 22:51:28 +0000
Message-ID: <163709.rc825176394@nixpkgs.nixlore.dev>
In-Reply-To: <163709.patch.1014654bfaaf@nixpkgs.nixlore.dev>
References: <163709@nixpkgs.nixlore.dev> <163709.patch.1014654bfaaf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163709#discussion_r825176394
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/path/default.nix b/pkgs/development/python-modules/path/default.nix
> @@ -30,21 +30,13 @@ buildPythonPackage rec {
> [...]
>    # test_version fails with 3.8 https://github.com/jaraco/path.py/issues/172
> -  disabledTests = [ "TestPerformance" ] ++ lib.optionals isPy38 [ "test_version"];
> +  disabledTests = [ "TestPerformance" ];
>  
>    dontUseSetuptoolsCheck = true;
> -
> -  patches = [
> -    (fetchpatch {

Please remove the unused fetchpatch from inputs.
