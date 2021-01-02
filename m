From: "JamieMagee" <JamieMagee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pihole-ftl: init at 5.8.1
Date: Sat, 02 Jan 2021 18:49:26 +0000
Message-ID: <108055.rc550909490@nixpkgs.nixlore.dev>
In-Reply-To: <108055.rc550521680@nixpkgs.nixlore.dev>
References: <108055@nixpkgs.nixlore.dev> <108055.rc550521680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108055#discussion_r550909490
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/pihole-ftl/default.nix b/pkgs/tools/networking/pihole-ftl/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +
> +  nativeBuildInputs = [ cmake ];
> +
> +  buildInputs = [ gmp libidn nettle readline ];
> +
> +  patches = [ ./cmake.patch ./version.patch ];
> +
> +  installPhase = ''

I've moved the `patches` to `substituteInPlace` during `postPatch` phase, but I think this is the correct phase for these steps?
