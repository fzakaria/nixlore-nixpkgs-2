From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/37] [WIP] Qt 5.15 static build, help needed
Date: Sun, 05 Dec 2021 04:56:50 +0000
Message-ID: <136107.rc762510736@nixpkgs.nixlore.dev>
In-Reply-To: <136107.patch.0e4f5be012a2@nixpkgs.nixlore.dev>
References: <136107@nixpkgs.nixlore.dev> <136107.patch.0e4f5be012a2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136107#discussion_r762510736
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/p11-kit/default.nix b/pkgs/development/libraries/p11-kit/default.nix
> @@ -21,17 +21,16 @@ stdenv.mkDerivation rec {
>    # at the same time, libtasn1 in buildInputs provides the libasn1 library
>    # to link against for the target platform.
>    # hence, libtasn1 is required in both native and build inputs.
> -  nativeBuildInputs = [ autoreconfHook pkg-config which libtasn1 ];
> +  nativeBuildInputs = [ meson ninja pkg-config which libtasn1 ] ++
> +    lib.optional (stdenv.hostPlatform.isStatic) [ mesonShlibsToStaticHook ];
>    buildInputs = [ gettext libffi libiconv libtasn1 ];
> +  propagatedBuildInputs = [ bash-completion ];

Do we need to propogate this when using the path in line 33?
