From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] boost: assertions and cleanup
Date: Fri, 26 Nov 2021 11:14:24 +0000
Message-ID: <147462.rc757419880@nixpkgs.nixlore.dev>
In-Reply-To: <147462.patch.2007b6f22545@nixpkgs.nixlore.dev>
References: <147462@nixpkgs.nixlore.dev> <147462.patch.2007b6f22545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147462#discussion_r757419880
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/boost/generic.nix b/pkgs/development/libraries/boost/generic.nix
> @@ -30,6 +31,9 @@ assert enableShared || enableStatic;
>  # Python isn't supported when cross-compiling
>  assert enablePython -> stdenv.hostPlatform == stdenv.buildPlatform;
>  assert enableNumpy -> enablePython;
> +# Boost < 1.67 cannot be built with python3
> +# https://github.com/boostorg/python/commit/660487c43fde76f3e64f1cb2e644500da92fe582
> +assert enablePython && (python == python3) -> (lib.versionAtLeast version "1.68.0");

I think that would break everything that uses python 3.8. Maybe python.version is useful for comparing?
