From: "mikroskeem" <mikroskeem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] quakespasm: add SDL2 support; add Darwin support
Date: Sun, 12 Sep 2021 12:34:30 +0000
Message-ID: <128669.rc706831177@nixpkgs.nixlore.dev>
In-Reply-To: <128669.patch.6ab2033765f4@nixpkgs.nixlore.dev>
References: <128669@nixpkgs.nixlore.dev> <128669.patch.6ab2033765f4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128669#discussion_r706831177
X-GitHub-Login: mikroskeem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/quakespasm/default.nix b/pkgs/games/quakespasm/default.nix
> @@ -1,27 +1,78 @@
> [...]
> +    url = "mirror://sourceforge/quakespasm/quakespasm-${version}.tar.gz";
> +    sha256 = "19grpvsk3ikjypx9j0gpfsx5wanrqxkgf8dwl9h6ab5c8wwmjcjp";
>    };
>  
>    sourceRoot = "${pname}-${version}/Quake";
>  
> +  patches = lib.optionals stdenv.isDarwin [
> +    ./no-bundled-dependencies.patch

Could use better name. This reworks the Makefile.darwin to be more like generic Unix Makefile is (using system libraries instead of assuming libraries are inside app bundle)
