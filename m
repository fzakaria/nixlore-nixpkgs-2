From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux-manual: init at 5.14.14
Date: Thu, 21 Oct 2021 21:55:25 +0000
Message-ID: <139672.rc734072398@nixpkgs.nixlore.dev>
In-Reply-To: <139672.patch.fb4c3dec25de@nixpkgs.nixlore.dev>
References: <139672@nixpkgs.nixlore.dev> <139672.patch.fb4c3dec25de@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139672#discussion_r734072398
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/documentation/linux-manual/default.nix b/pkgs/data/documentation/linux-manual/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "linux-manual";
> +  version = "5.15-rc6";
> +
> +  src = fetchurl {
> +    url = "https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/snapshot/linux-${version}.tar.gz";
> +    sha256 = "1lp3jqwsbd97k3bx4crs8rc2wssyaf0v8x4kl4zv7g7ww2kkg2ii";
> +  };

Can we re-use the source code of some kernel? This would dedupe the source archive and also we don't need to update it extra.
