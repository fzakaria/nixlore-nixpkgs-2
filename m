From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] icon-library: init at 0.0.8
Date: Tue, 30 Nov 2021 17:50:18 +0000
Message-ID: <146752.rc759523759@nixpkgs.nixlore.dev>
In-Reply-To: <146752.rc759500418@nixpkgs.nixlore.dev>
References: <146752@nixpkgs.nixlore.dev> <146752.rc759500418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146752#discussion_r759523759
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/icon-library/default.nix b/pkgs/applications/graphics/icon-library/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "icon-library";
> +  version = "0.0.8";
> +
> +  src = fetchurl {
> +    url = "https://gitlab.gnome.org/World/design/icon-library/uploads/fdf890706e0eef2458a5285e3bf65dd5/icon-library-${version}.tar.xz";

I would rather use a static tarball than a dynamic one where possible because of the reproducibility advantages, and especially in this case because otherwise we'd have to re-vendor the dependencies ourselves.
