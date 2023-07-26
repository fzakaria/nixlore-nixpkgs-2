From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pkgs.formats.toml: fix TOML semantics by upgrading tomlkit
Date: Wed, 26 Jul 2023 22:21:18 +0000
Message-ID: <245440.rc1275538739@nixpkgs.nixlore.dev>
In-Reply-To: <245440.patch.f68995642f6e@nixpkgs.nixlore.dev>
References: <245440@nixpkgs.nixlore.dev> <245440.patch.f68995642f6e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245440#discussion_r1275538739
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tomlkit/default.nix b/pkgs/development/python-modules/tomlkit/default.nix
> @@ -10,11 +10,14 @@
>  
>  buildPythonPackage rec {
>    pname = "tomlkit";
> -  version = "0.11.6";
> +  # we have pinned tomlkit to 0.11.4 as newer versions are no longer including
> +  # setup.py (which is required to build tomlkit without poetry).
> +  # see upstream issue: https://github.com/sdispater/tomlkit/issues/305
> +  version = "0.11.4";

We downgrade to <0.11.6 because of the changed semantics in versions 0.11.6 to [are the semantics fixed in 0.11.7 or 0.11.8?], and we don't upgrade to 0.11.8 because of the `setup.py` issue.

We could also try just downgrade to 0.11.5, there's nothing wrong with that version afaik.
