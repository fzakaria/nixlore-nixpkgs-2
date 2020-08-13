From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mod_cspnonce: init at 1.3
Date: Thu, 13 Aug 2020 01:31:49 +0000
Message-ID: <93527.rc469645318@nixpkgs.nixlore.dev>
In-Reply-To: <93527.patch.25edd522e69f@nixpkgs.nixlore.dev>
References: <93527@nixpkgs.nixlore.dev> <93527.patch.25edd522e69f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93527#discussion_r469645318
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/http/apache-modules/mod_cspnonce/default.nix b/pkgs/servers/http/apache-modules/mod_cspnonce/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +    sha256 = "0kqvxf1dn8r0ywrfiwsxryjrxii2sq11wisbjnm7770sjwckwqh5";
> +  };
> +
> +  buildInputs = [ apacheHttpd ];
> +
> +  buildPhase = ''
> +    export APACHE_LIBEXECDIR=$out/modules
> +    export makeFlagsArray=(APACHE_LIBEXECDIR=$out/modules)

Where is this used? `makeFlagsArray` would be passed to `make` in the default `buildPhase` and `installPhase` but here both are overridden.

Also missing hooks.
