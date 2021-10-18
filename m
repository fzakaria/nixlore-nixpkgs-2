From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Stdenv overhaul `broken` flag
Date: Mon, 18 Oct 2021 11:15:18 +0000
Message-ID: <140325.rc730816781@nixpkgs.nixlore.dev>
In-Reply-To: <140325.patch.534672b3e1f8@nixpkgs.nixlore.dev>
References: <140325@nixpkgs.nixlore.dev> <140325.patch.534672b3e1f8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140325#discussion_r730816781
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/mk-python-derivation.nix b/pkgs/development/interpreters/python/mk-python-derivation.nix
> @@ -176,6 +170,7 @@ let
>        # default to python's platforms
>        platforms = python.meta.platforms;
>        isBuildPythonPackage = python.meta.platforms;
> +      broken = lib.optionalString disabled "interpreter ${python.executable} is not supported by this version";

This is not correct, Python packages are not *broken* — implying fixable — for a certain Python interpreter, but fundamentally don't support it and thus should *never* be able to be built with the wrong interpreter which would be possible via `allowBroken`.
