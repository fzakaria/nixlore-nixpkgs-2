From: "link2xt" <link2xt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libdeltachat: init at 1.54.0
Date: Fri, 30 Apr 2021 08:48:24 +0000
Message-ID: <121151.rc623718775@nixpkgs.nixlore.dev>
In-Reply-To: <121151.rc623232325@nixpkgs.nixlore.dev>
References: <121151@nixpkgs.nixlore.dev> <121151.rc623232325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121151#discussion_r623718775
X-GitHub-Login: link2xt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/deltachat/default.nix b/pkgs/development/python-modules/deltachat/default.nix
> @@ -0,0 +1,70 @@
> [...]
> +, pytestCheckHook
> +, requests
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "deltachat";
> +  inherit (libdeltachat) version src;
> +  sourceRoot = "${src.name}/python";

1.52 is an actual core release, we just don't use all core releases for PyPI/Android/iOS/Desktop releases. There will likely be 1.53 or 1.54 for the next application release which should happen *very soon*™.

We don't have resources to maintain multiple branches and backport fixes, but all releases are stable and good enough for use thanks to lots of automated rust/python tests.

It's ok to always package the latest tagged core in NixOS.
