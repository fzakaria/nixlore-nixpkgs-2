From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gomobile: make providing Android SDK optional
Date: Fri, 05 Nov 2021 17:14:25 +0000
Message-ID: <144748.rc743843142@nixpkgs.nixlore.dev>
In-Reply-To: <144748.patch.22c0c35724dc@nixpkgs.nixlore.dev>
References: <144748@nixpkgs.nixlore.dev> <144748.patch.22c0c35724dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144748#discussion_r743843142
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/mobile/gomobile/default.nix b/pkgs/development/mobile/gomobile/default.nix
> @@ -43,10 +43,12 @@ buildGoModule {
>      mkdir -p $out/src/golang.org/x
>      ln -s $src $out/src/golang.org/x/mobile
>      wrapProgram $out/bin/gomobile \
> -      --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath [ zlib ]}" \
> +  '' + lib.optionalString (builtins.isAttrs androidPkgs) ''

Please add a boolean input like withAndroidPkgs or similar instead.
