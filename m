From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pytorch: unvendor pybind11
Date: Sat, 15 May 2021 15:47:35 +0000
Message-ID: <122967.rc632975153@nixpkgs.nixlore.dev>
In-Reply-To: <122967.rc632582737@nixpkgs.nixlore.dev>
References: <122967@nixpkgs.nixlore.dev> <122967.rc632582737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122967#discussion_r632975153
X-GitHub-Login: danieldk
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

Good to know! I know that once Hydra caches it, that it'll be around, but some people build without Hydra.
