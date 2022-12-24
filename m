From: "jiegec" <jiegec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spice-gtk: fix cross compilation
Date: Sat, 24 Dec 2022 11:17:17 +0000
Message-ID: <205728.rc1056799033@nixpkgs.nixlore.dev>
In-Reply-To: <205728.patch.77b73327e345@nixpkgs.nixlore.dev>
References: <205728@nixpkgs.nixlore.dev> <205728.patch.77b73327e345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205728#discussion_r1056799033
X-GitHub-Login: jiegec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/spice-gtk/default.nix b/pkgs/development/libraries/spice-gtk/default.nix
> @@ -94,7 +100,10 @@ stdenv.mkDerivation rec {
>      python3
>      python3.pkgs.pyparsing
>      python3.pkgs.six
> +    wayland-scanner

This should be guarded under `stdenv.isLinux`, otherwise breaking darwin build.
