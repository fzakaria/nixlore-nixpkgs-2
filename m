From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gi-crystal: init at 0.17.0
Date: Mon, 17 Jul 2023 16:59:55 +0000
Message-ID: <243914.rc1265653155@nixpkgs.nixlore.dev>
In-Reply-To: <243914.patch.594a3819ada0@nixpkgs.nixlore.dev>
References: <243914@nixpkgs.nixlore.dev> <243914.patch.594a3819ada0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243914#discussion_r1265653155
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/gi-crystal/default.nix b/pkgs/development/tools/gi-crystal/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +  # when the package name happens to start with “lib”.
> +  patches = [ ./src.patch ./store-friendly-library-name.patch ];
> +
> +  nativeBuildInputs = [ gobject-introspection ];
> +  buildTargets = [ "generator" ];
> +
> +  doCheck = false;
> +  doInstallCheck = false;

Please see if we can get tests working by not overwriting the env variable
