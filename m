From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.ibis-framework: 3.2.0 -> 4.0.0
Date: Fri, 20 Jan 2023 15:34:28 +0000
Message-ID: <211683.rc1082707109@nixpkgs.nixlore.dev>
In-Reply-To: <211683.rc1082451337@nixpkgs.nixlore.dev>
References: <211683@nixpkgs.nixlore.dev> <211683.rc1082451337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211683#discussion_r1082707109
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ibis-framework/default.nix b/pkgs/development/python-modules/ibis-framework/default.nix
> @@ -93,31 +98,27 @@ buildPythonPackage rec {
>  
>    checkInputs = [
>      pytestCheckHook
> +    black

They have a whole util method for that now, apparently, which compares decompiled code via pytest-snapshot. So I adjusted the derivation in `postPatch` to do a sed removal for calls to that util method and then to fix up the remaining tests that manually specify `format=True` on `ibis.decompile` (defined in `ibis/tests/util.py` and what specifically uses black)
