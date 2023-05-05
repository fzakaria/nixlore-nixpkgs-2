From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] WIP: python3Packages.scipy: allow overriding BLAS
Date: Fri, 05 May 2023 16:04:22 +0000
Message-ID: <230131.rc1186265420@nixpkgs.nixlore.dev>
In-Reply-To: <230131.patch.0f3bc1c0666e@nixpkgs.nixlore.dev>
References: <230131@nixpkgs.nixlore.dev> <230131.patch.0f3bc1c0666e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230131#discussion_r1186265420
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/mk-python-derivation.nix b/pkgs/development/interpreters/python/mk-python-derivation.nix
> @@ -182,6 +183,8 @@ let
>        unzip
>      ] ++ lib.optionals (format == "setuptools") [
>        setuptoolsBuildHook
> +    ] ++ lib.optionals (format == "build") [

We should not be doing this. Format needs to disappear and was only introduced before PEP 517/518 was there.
