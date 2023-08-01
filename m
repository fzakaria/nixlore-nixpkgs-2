From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] Switch to PyPA build, installer, and flit-core to build Python packages
Date: Tue, 01 Aug 2023 09:26:55 +0000
Message-ID: <245509.rc1280349986@nixpkgs.nixlore.dev>
In-Reply-To: <245509.patch.2eaa076d7271@nixpkgs.nixlore.dev>
References: <245509@nixpkgs.nixlore.dev> <245509.patch.2eaa076d7271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245509#discussion_r1280349986
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/mk-python-derivation.nix b/pkgs/development/interpreters/python/mk-python-derivation.nix
> @@ -184,15 +209,25 @@ let
>        setuptoolsBuildHook
>      ] ++ lib.optionals (format == "flit") [
>        flitBuildHook
> -    ] ++ lib.optionals (format == "pyproject") [
> -      pipBuildHook
> -    ] ++ lib.optionals (format == "wheel") [
> +    ] ++ lib.optionals (format == "pyproject") [(
> +      if python.isPy2 then

The builder should not bother anymore with Python 2. For Python 2 there can be a copy of the builder, probably just the legacy one using pip.
