From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] debian-hostname: init at 3.23
Date: Thu, 08 Sep 2022 19:21:53 +0000
Message-ID: <190312.rc966338812@nixpkgs.nixlore.dev>
In-Reply-To: <190312.r1101294954@nixpkgs.nixlore.dev>
References: <190312@nixpkgs.nixlore.dev> <190312.r1101294954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190312#discussion_r966338812
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/debian-hostname/default.nix b/pkgs/tools/networking/debian-hostname/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +  nativeBuildInputs = [];
> +  buildInputs = [];
> +  doCheck = false;
> +  installFlags = [];
> +  installPhase = ''
> +    sed -i.orig '/install/ s,-[og] root,,g' Makefile
> +    make install BINDIR=$out/bin MANDIR=$out/share/man
> +  '';

Please try to use nix' default installPhase.
