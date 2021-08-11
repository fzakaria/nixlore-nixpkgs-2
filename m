From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] dmd D compiler update
Date: Wed, 11 Aug 2021 09:16:14 +0000
Message-ID: <127932.rc686651102@nixpkgs.nixlore.dev>
In-Reply-To: <127932.patch.faebde490ed1@nixpkgs.nixlore.dev>
References: <127932@nixpkgs.nixlore.dev> <127932.patch.faebde490ed1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127932#discussion_r686651102
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/dmd/sourcebuild.nix b/pkgs/development/compilers/dmd/sourcebuild.nix
> @@ -0,0 +1,180 @@
> [...]
> +  '';
> +
> +  nativeBuildInputs = [ makeWrapper unzip which git ];
> +
> +  buildInputs = [ gdb curl tzdata ]
> +    ++ lib.optional stdenv.isDarwin [ Foundation gdb ];
> +
> +  bits = builtins.toString stdenv.hostPlatform.parsed.cpu.bits;

This should be moved to a let in or we create an env variable.
