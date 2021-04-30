From: "link2xt" <link2xt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libdeltachat: init at 1.54.0
Date: Fri, 30 Apr 2021 05:34:21 +0000
Message-ID: <121151.rc623622266@nixpkgs.nixlore.dev>
In-Reply-To: <121151.rc623232325@nixpkgs.nixlore.dev>
References: <121151@nixpkgs.nixlore.dev> <121151.rc623232325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121151#discussion_r623622266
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

It's ok to always package the latest tagged version, there are no "bad" versions of libdeltachat.

Version 1.52 is not stable, it's one of the "release candidate" versions. We simply increase the second number whenever it looks like the version may be ready for release. Actual PyPI release will probably be done at the same time as android/ios/desktop releases.
