From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Stdenv overhaul `broken` flag
Date: Wed, 03 Nov 2021 23:39:05 +0000
Message-ID: <140325.rc742425937@nixpkgs.nixlore.dev>
In-Reply-To: <140325.rc730816781@nixpkgs.nixlore.dev>
References: <140325@nixpkgs.nixlore.dev> <140325.rc730816781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140325#discussion_r742425937
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/mk-python-derivation.nix b/pkgs/development/interpreters/python/mk-python-derivation.nix
> @@ -176,6 +170,7 @@ let
>        # default to python's platforms
>        platforms = python.meta.platforms;
>        isBuildPythonPackage = python.meta.platforms;
> +      broken = lib.optionalString disabled "interpreter ${python.executable} is not supported by this version";

agreed, that was carried on from the original patch, I can revert.
