From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Initial implementation of cross-compilation to Knuth's MMIX
Date: Wed, 04 Nov 2020 16:05:25 +0000
Message-ID: <102766.rc517454842@nixpkgs.nixlore.dev>
In-Reply-To: <102766.patch.445dde63041d@nixpkgs.nixlore.dev>
References: <102766@nixpkgs.nixlore.dev> <102766.patch.445dde63041d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102766#discussion_r517454842
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/mmixware/default.nix b/pkgs/development/tools/mmixware/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +
> +  nativeBuildInputs = [ tetex ];
> +  enableParallelBuilding = true;
> +
> +  makeFlags = [ "all" "doc" ];
> +
> +  installPhase = ''
> +    mkdir -p $out/share/doc

When overriding `installPhase`, you should also provide `runHook preInstall` and `runHook postInstall`.
