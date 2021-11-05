From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cockroachdb: 20.1.8 -> {20.1.17, 20.2.14, 21.1.7}
Date: Fri, 05 Nov 2021 13:37:30 +0000
Message-ID: <124378.rc743667474@nixpkgs.nixlore.dev>
In-Reply-To: <124378.patch.b6be19a3de25@nixpkgs.nixlore.dev>
References: <124378@nixpkgs.nixlore.dev> <124378.patch.b6be19a3de25@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124378#discussion_r743667474
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/cockroachdb/gopkg.nix b/pkgs/servers/sql/cockroachdb/gopkg.nix
> @@ -0,0 +1,71 @@
> [...]
> +  darwinDeps = [ libunwind libedit ];
> +  linuxDeps  = [ ncurses6 ];
> +
> +  buildInputs = if stdenv.isDarwin then darwinDeps else linuxDeps;
> +  nativeBuildInputs = [ installShellFiles cmake xz which autoconf ];
> +
> +in
> +buildGoPackage rec {

This can be done in the package with lib.optional quite nice.
