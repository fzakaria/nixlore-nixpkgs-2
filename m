From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wiki-js: init at 2.5.191
Date: Sat, 27 Mar 2021 20:13:40 +0000
Message-ID: <116738.rc602787257@nixpkgs.nixlore.dev>
In-Reply-To: <116738.rc601454857@nixpkgs.nixlore.dev>
References: <116738@nixpkgs.nixlore.dev> <116738.rc601454857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116738#discussion_r602787257
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/wiki-js/default.nix b/pkgs/servers/web-apps/wiki-js/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +  src = fetchurl {
> +    url = "https://github.com/Requarks/wiki/releases/download/${version}/${pname}.tar.gz";
> +    sha256 = "sha256-lEHelZTFZxcds7t3TCMcd9b3rKdml54A0/V7gcQIyPA=";
> +  };
> +
> +  buildCommand = ''
> +    mkdir $out
> +    tar xzvf $src -C $out

@SuperSandro2000 I updated the package now. Rather than using fetchzip, the creation of `$out` is happening in the `installPhase` now. This has the benefit, that a `patchPhase` is executed and one can - if needed - add custom changes rather trivially with `overrideAttrs`.
