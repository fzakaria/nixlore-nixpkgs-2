From: "yajo" <yajo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] setuptools-scm: add setup hook for version and sources inclusion
Date: Thu, 11 May 2023 06:32:59 +0000
Message-ID: <229460.rc1190695076@nixpkgs.nixlore.dev>
In-Reply-To: <229460.rc1183428417@nixpkgs.nixlore.dev>
References: <229460@nixpkgs.nixlore.dev> <229460.rc1183428417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229460#discussion_r1190695076
X-GitHub-Login: yajo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/setuptools-scm/setup-hook.sh b/pkgs/development/python-modules/setuptools-scm/setup-hook.sh
> @@ -0,0 +1,32 @@
> [...]
> +# https://github.com/pypa/setuptools_scm/#file-finders-hook-makes-most-of-manifestin-unnecessary
> +# and https://setuptools.pypa.io/en/latest/userguide/datafiles.html.
> +# However, while doing a nix build, the source tree doesn't contain SCM data,
> +# so it would include only `.py` files by default.
> +# We generate a MANIFEST.in automatically that includes all tracked files to
> +# emulate this behavior of setuptools-scm.
> +include-tracked-files-hook() {
> +    if [ -z "$dontIncludeTrackedFiles" ]; then

Makes sense, let me update it.
