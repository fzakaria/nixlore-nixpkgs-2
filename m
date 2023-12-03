From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] fontbakery: init at 0.10.40
Date: Sun, 03 Dec 2023 11:04:58 +0000
Message-ID: <228099.rc1413049016@nixpkgs.nixlore.dev>
In-Reply-To: <228099.patch.5796bf10747f@nixpkgs.nixlore.dev>
References: <228099@nixpkgs.nixlore.dev> <228099.patch.5796bf10747f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228099#discussion_r1413049016
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ots-python/default.nix b/pkgs/development/python-modules/ots-python/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +, substituteAll
> +, opentype-sanitizer
> +, setuptools-scm
> +, pytestCheckHook
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "ots-python";

1 last small thing please @danc86 : Could you make both the attribute name of this package, `pname` and the file name all be `opentype-sanitizer`? This would also allow you to `inherit pname version;` in `fetchPypi`. I didn't notice this issue in my previous review, and I remember Python ecosystem maintainers are rather strict regarding this habit.
