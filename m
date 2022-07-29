From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.oscpy: fix flaky tests
Date: Fri, 29 Jul 2022 22:44:17 +0000
Message-ID: <183695.rc933664281@nixpkgs.nixlore.dev>
In-Reply-To: <183695.rc933586909@nixpkgs.nixlore.dev>
References: <183695@nixpkgs.nixlore.dev> <183695.rc933586909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183695#discussion_r933664281
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/oscpy/default.nix b/pkgs/development/python-modules/oscpy/default.nix
> @@ -11,6 +11,14 @@ buildPythonPackage rec {
>      hash = "sha256-Luj36JLgU9xbBMydeobyf98U5zs5VwWQOPGV7TPXQwA=";
>    };
>  
> +  patches = [
> +    # Fix flaky tests with kivy/oscpy#67 - https://github.com/kivy/oscpy/pull/67
> +    (fetchpatch {
> +      url = "https://github.com/kivy/oscpy/compare/2bc114a97692aef28f8b84d52d0d5a41554a7d93~1..e75ad7f5939cb8759372f7f14f6effd5c5443ccc.diff";

I've reduced it to only fetching the one commit and named the patch file. I wasn't sure what an appropriate name would be, so I named it from the commit message. Let me know if that should be changed
