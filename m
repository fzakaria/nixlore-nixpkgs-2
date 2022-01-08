From: "oliverbunting" <oliverbunting@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yosys: Add yosys-symbiflow-plugins
Date: Sat, 08 Jan 2022 11:32:57 +0000
Message-ID: <153890.rc780660222@nixpkgs.nixlore.dev>
In-Reply-To: <153890.rc780595528@nixpkgs.nixlore.dev>
References: <153890@nixpkgs.nixlore.dev> <153890.rc780595528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153890#discussion_r780660222
X-GitHub-Login: oliverbunting
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/yosys/plugins/symbiflow.nix b/pkgs/development/compilers/yosys/plugins/symbiflow.nix
> @@ -0,0 +1,100 @@
> [...]
> +  enableParallelBuilding = true;
> +
> +  nativeBuildInputs = [ which python3 ];
> +  buildInputs = [ yosys readline zlib ] ;
> +
> +  # xdc has an incorrect path to a test which has yet to be patched
> +  doCheck = plugin != "xdc";
> +  checkInputs = [ pkgsStatic.gtest ];

No. I just want a static lib
