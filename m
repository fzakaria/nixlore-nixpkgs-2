From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wordpress6_1: init at 6.1.1
Date: Wed, 04 Jan 2023 18:16:08 +0000
Message-ID: <209025.rc1061762903@nixpkgs.nixlore.dev>
In-Reply-To: <209025.patch.f9d1f80045d3@nixpkgs.nixlore.dev>
References: <209025@nixpkgs.nixlore.dev> <209025.patch.f9d1f80045d3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209025#discussion_r1061762903
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/wordpress/generic.nix b/pkgs/servers/web-apps/wordpress/generic.nix
> @@ -0,0 +1,36 @@
> [...]
> +    url = "https://wordpress.org/${pname}-${version}.tar.gz";
> +    inherit hash;
> +  };
> +
> +  installPhase = ''
> +    mkdir -p $out/share/wordpress
> +    cp -r . $out/share/wordpress
> +  '';

Are we compiling even anything? If we just copy from src to out then we can leave this as plain fetchurl.
