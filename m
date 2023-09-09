From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tabula-java: build from source
Date: Sat, 09 Sep 2023 17:58:03 +0000
Message-ID: <254251.rc1320618987@nixpkgs.nixlore.dev>
In-Reply-To: <254251.patch.20f87f261889@nixpkgs.nixlore.dev>
References: <254251@nixpkgs.nixlore.dev> <254251.patch.20f87f261889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254251#discussion_r1320618987
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/tabula-java/default.nix b/pkgs/applications/misc/tabula-java/default.nix
> @@ -1,24 +1,74 @@
> [...]
> -    sha256 = "sha256-IWHj//ZZOdfOCBJHnPnKNoYNtWl/f8H6ARYe1AkqB0U=";
> +  src = fetchFromGitHub {
> +    owner = "tabulapdf";
> +    repo = "tabula-java";
> +    rev = "v${version}";
> +    hash = "sha256-lg8/diyGhfkUU0w7PEOlxb1WNpJZVDDllxMMsTIU/Cw=";
>    };
> +  fetchedMavenDeps = stdenv.mkDerivation ({

Can all these be converted to `buildMavenPackage`?
