From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] fetchpatch: add `relative`
Date: Wed, 23 Mar 2022 02:17:13 +0000
Message-ID: <165327.rc832779064@nixpkgs.nixlore.dev>
In-Reply-To: <165327.patch.bf7d13dc4f54@nixpkgs.nixlore.dev>
References: <165327@nixpkgs.nixlore.dev> <165327.patch.bf7d13dc4f54@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165327#discussion_r832779064
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchpatch/default.nix b/pkgs/build-support/fetchpatch/default.nix
> @@ -11,13 +11,27 @@ let
> [...]
>  , includes ? []
>  , revert ? false
>  , postFetch ? ""
>  , ...
>  }@args:
> -
> +assert excludes == [] || includes == [];
> +assert (args ? stripLen || args ? preIncludes) -> relative == null;

Please output descriptive errors.
