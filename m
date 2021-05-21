From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] atk: support cross-compilation by disabling introspection
Date: Fri, 21 May 2021 21:01:58 +0000
Message-ID: <123923.rc637230673@nixpkgs.nixlore.dev>
In-Reply-To: <123923.rc637227129@nixpkgs.nixlore.dev>
References: <123923@nixpkgs.nixlore.dev> <123923.rc637227129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123923#discussion_r637230673
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/atk/default.nix b/pkgs/development/libraries/atk/default.nix
> @@ -18,7 +19,8 @@ stdenv.mkDerivation rec {
>    outputs = [ "out" "dev" ];
>  
>    nativeBuildInputs = [ meson ninja pkg-config gettext gobject-introspection glib ]
> -    ++ lib.optional stdenv.hostPlatform.isDarwin fixDarwinDylibNames;
> +    ++ lib.optional stdenv.hostPlatform.isDarwin fixDarwinDylibNames
> +    ++ lib.optional withIntrospection gobject-introspection;

Good catch. Due to the build flag it's unused, but this doesn't look correct.
