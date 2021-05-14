From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pytorch: unvendor pybind11
Date: Fri, 14 May 2021 16:33:26 +0000
Message-ID: <122967.rc632652971@nixpkgs.nixlore.dev>
In-Reply-To: <122967.rc632582737@nixpkgs.nixlore.dev>
References: <122967@nixpkgs.nixlore.dev> <122967.rc632582737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122967#discussion_r632652971
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pybind11/default.nix b/pkgs/development/python-modules/pybind11/default.nix
> @@ -23,6 +23,14 @@ buildPythonPackage rec {
>      sha256 = "1lsacpawl2gb5qlh0cawj9swsyfbwhzhwiv6553a7lsigdbadqpy";
>    };
>  
> +  patches = [
> +    # fix pybind11Config.cmake
> +    (fetchpatch {
> +      url = "https://github.com/pybind/pybind11/commit/d9c4e1047a95f023633a7260af5a633307438941.patch";

I honestly don't know but I've done this quite often in the past. Since I created the PR, I'll make sure to test this if the commit is amended.
