From: "felschr" <felschr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tiled: add zstd support
Date: Tue, 18 Apr 2023 18:23:46 +0000
Message-ID: <226240.rc1170423222@nixpkgs.nixlore.dev>
In-Reply-To: <226240.patch.3108b2603493@nixpkgs.nixlore.dev>
References: <226240@nixpkgs.nixlore.dev> <226240.patch.3108b2603493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226240#discussion_r1170423222
X-GitHub-Login: felschr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/tiled/default.nix b/pkgs/applications/editors/tiled/default.nix
> @@ -29,7 +32,11 @@ stdenv.mkDerivation rec {
>    };
>  
>    nativeBuildInputs = [ pkg-config qbs wrapQtAppsHook ];
> -  buildInputs = [ qtEnv zlib libGL ];
> +  buildInputs = [
> +    qtEnv zlib libGL
> +  ] ++ optionals zstdSupport [

```suggestion
  ] ++ lib.optionals zstdSupport [
```

and remove `inherit (lib) optionals;` above.
