From: "sund3RRR" <sund3RRR@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gi-crystal: init at 0.17.0
Date: Mon, 17 Jul 2023 17:22:04 +0000
Message-ID: <243914.rc1265676639@nixpkgs.nixlore.dev>
In-Reply-To: <243914.rc1265653155@nixpkgs.nixlore.dev>
References: <243914@nixpkgs.nixlore.dev> <243914.rc1265653155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243914#discussion_r1265676639
X-GitHub-Login: sund3RRR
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

We can't, it doesn't work. The test rule in the `Makefile` simply starts generating bindings with custom typelib paths that do not have them, and fails.
