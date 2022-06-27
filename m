From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kmscon: unstable-2018-09-07 -> 9.0.0
Date: Mon, 27 Jun 2022 03:10:44 +0000
Message-ID: <178749.rc906937002@nixpkgs.nixlore.dev>
In-Reply-To: <178749.rc906934443@nixpkgs.nixlore.dev>
References: <178749@nixpkgs.nixlore.dev> <178749.rc906934443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178749#discussion_r906937002
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kmscon/default.nix b/pkgs/os-specific/linux/kmscon/default.nix
> @@ -33,14 +36,21 @@ stdenv.mkDerivation rec {
>      pango
>      pixman
>      systemd
> +    mesa
> +    cmake

This warning message is harmless.

When Meson tries to find the dependencies described in its `meson.build`, it tries to call some programs and scripts that can help it to find them.
One of them is cmake.

It is more useful for developers working with multiple softwares; for us package writers (especially Nixpkgs, that forces you to include every dependent package), it makes little difference.
