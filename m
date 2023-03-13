From: "Emantor" <Emantor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rauc: update build system to use meson
Date: Mon, 13 Mar 2023 06:28:28 +0000
Message-ID: <219935.rc1133485997@nixpkgs.nixlore.dev>
In-Reply-To: <219935.rc1133338039@nixpkgs.nixlore.dev>
References: <219935@nixpkgs.nixlore.dev> <219935.rc1133338039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219935#discussion_r1133485997
X-GitHub-Login: Emantor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/rauc/default.nix b/pkgs/tools/misc/rauc/default.nix
> @@ -22,21 +27,29 @@ stdenv.mkDerivation rec {
> [...]
>  
>    enableParallelBuilding = true;
>  
> -  nativeBuildInputs = [ pkg-config autoreconfHook ];
> +  nativeBuildInputs = [ pkg-config meson ninja ];
>  
> -  buildInputs = [ curl dbus glib json-glib openssl ];
> +  buildInputs = [ curl dbus glib json-glib openssl utillinux libnl systemd ];

`rauc` requires fdisk as a run-time dependency, so in this case `buildInputs` should be correct.
