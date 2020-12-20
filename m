From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] manaplus: init at 1.9.3.23
Date: Sun, 20 Dec 2020 13:05:38 +0000
Message-ID: <107245.rc546374673@nixpkgs.nixlore.dev>
In-Reply-To: <107245.patch.a59c33f33a80@nixpkgs.nixlore.dev>
References: <107245@nixpkgs.nixlore.dev> <107245.patch.a59c33f33a80@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107245#discussion_r546374673
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/manaplus/default.nix b/pkgs/games/manaplus/default.nix
> @@ -0,0 +1,21 @@
> [...]
> +  name = "manaplus-" + version;
> +
> +  src = fetchurl {
> +    url = "https://download.evolonline.org/manaplus/download/${version}/manaplus-${version}.tar.xz";
> +    sha256 = "1ky182p4svwdqm6cf7jbns85hidkhkhq4s17cs2p381f0klapfjz";
> +  };
> +
> +  buildInputs = [

`autoreconfHook` and `pkgconfig` belong under `nativeBuildInputs`.

Also I believe `pkg-config` is preferred to `pkgconfig` now.
