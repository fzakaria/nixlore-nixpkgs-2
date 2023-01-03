From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] workbench: init at 43.3
Date: Tue, 03 Jan 2023 14:34:18 +0000
Message-ID: <208866.rc1060643691@nixpkgs.nixlore.dev>
In-Reply-To: <208866.patch.17de7db78367@nixpkgs.nixlore.dev>
References: <208866@nixpkgs.nixlore.dev> <208866.patch.17de7db78367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208866#discussion_r1060643691
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/workbench/default.nix b/pkgs/development/tools/workbench/default.nix
> @@ -0,0 +1,88 @@
> [...]
> +    rev = "v${version}";
> +    sha256 = "sha256-4vCVJtdnVSqZOLViSU+pLM1Ag0vu7DAkrVvZBXOI4Yc=";
> +  };
> +
> +  postPatch = ''
> +    # Fix blueprint-compiler binary path
> +    sed -i "s/blueprint_compiler = find_program(/blueprint_compiler = find_program('blueprint-compiler').full_path()/" src/meson.build
> +    sed -i '12,16d' src/meson.build

This will not be very stable. Perhaps replace just `'../blueprint-compiler/blueprint-compiler.py'`?
