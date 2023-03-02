From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] various: (re-)disable introspection if no emulator
Date: Thu, 02 Mar 2023 13:01:38 +0000
Message-ID: <219155.rc1123063221@nixpkgs.nixlore.dev>
In-Reply-To: <219155.patch.9144866bb796@nixpkgs.nixlore.dev>
References: <219155@nixpkgs.nixlore.dev> <219155.patch.9144866bb796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219155#discussion_r1123063221
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libical/default.nix b/pkgs/development/libraries/libical/default.nix
> @@ -59,14 +65,16 @@ stdenv.mkDerivation rec {
>      glib
>      libxml2
>      icu
> +  ] ++ lib.optionals withIntrospection [
> +    gobject-introspection

this shouldn't be necessary as it's already in nativeBuildInputs
