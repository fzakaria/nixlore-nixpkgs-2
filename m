From: "emilytrau" <emilytrau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tastytrade: init at 2.5.4
Date: Fri, 01 Dec 2023 11:10:14 +0000
Message-ID: <260108.rc1411948965@nixpkgs.nixlore.dev>
In-Reply-To: <260108.patch.3565cbab563f@nixpkgs.nixlore.dev>
References: <260108@nixpkgs.nixlore.dev> <260108.patch.3565cbab563f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260108#discussion_r1411948965
X-GitHub-Login: emilytrau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ta/tastytrade/package.nix b/pkgs/by-name/ta/tastytrade/package.nix
> @@ -0,0 +1,114 @@
> [...]
> +
> +    mkdir $out/share/icons
> +    mv $out/lib/tastytrade.png $out/share/icons
> +
> +    addAutoPatchelfSearchPath $out/lib/runtime/lib
> +    addAutoPatchelfSearchPath $out/lib/runtime/lib/server
> +
> +    wrapProgram $out/bin/tastytrade --prefix LD_LIBRARY_PATH : ${ lib.makeLibraryPath finalAttrs.buildInputs }:$out/lib/runtime/lib:$out/lib/runtime/lib/server

Could you be more specific with which runtime dependencies are required?
