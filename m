From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] qt5: fix build with Darwin sandbox enabled
Date: Tue, 13 Jun 2023 16:12:57 +0000
Message-ID: <234122.rc1228388145@nixpkgs.nixlore.dev>
In-Reply-To: <234122.patch.9065884299b6@nixpkgs.nixlore.dev>
References: <234122@nixpkgs.nixlore.dev> <234122.patch.9065884299b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234122#discussion_r1228388145
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-5/modules/qtbase.nix b/pkgs/development/libraries/qt-5/modules/qtbase.nix
> @@ -84,6 +84,12 @@ stdenv.mkDerivation (finalAttrs: {
>  
>    propagatedNativeBuildInputs = [ lndir ];
>  
> +  # libQt5Core links calls CoreFoundation APIs that call into the system ICU. Binaries linked
> +  # against it will crash during build unless they can access `/usr/share/icu/icudtXXl.dat`.
> +  sandboxProfile = lib.optionalString stdenv.isDarwin ''

Maybe we can use `propagatedSandboxProfile` despite the fact that it doesn't work? Since it still signals intent?
