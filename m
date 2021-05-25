From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] atk: clean up cross-compilation logic
Date: Tue, 25 May 2021 21:21:31 +0000
Message-ID: <124417.rc639212810@nixpkgs.nixlore.dev>
In-Reply-To: <124417.patch.0e81850754fd@nixpkgs.nixlore.dev>
References: <124417@nixpkgs.nixlore.dev> <124417.patch.0e81850754fd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124417#discussion_r639212810
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/atk/default.nix b/pkgs/development/libraries/atk/default.nix
> @@ -19,8 +18,7 @@ stdenv.mkDerivation rec {
>    outputs = [ "out" "dev" ];
>  
>    nativeBuildInputs = [ meson ninja pkg-config gettext glib ]
> -    ++ lib.optional stdenv.hostPlatform.isDarwin fixDarwinDylibNames
> -    ++ lib.optional withIntrospection gobject-introspection;

This removes introspection altogether.
