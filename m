From: "AtilaSaraiva" <AtilaSaraiva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] btdu: init at 0.3.1
Date: Sun, 06 Feb 2022 14:38:05 +0000
Message-ID: <157197.rc800188761@nixpkgs.nixlore.dev>
In-Reply-To: <157197.rc800172649@nixpkgs.nixlore.dev>
References: <157197@nixpkgs.nixlore.dev> <157197.rc800172649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157197#discussion_r800188761
X-GitHub-Login: AtilaSaraiva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/btdu/default.nix b/pkgs/tools/misc/btdu/default.nix
> @@ -0,0 +1,76 @@
> [...]
> +
> +    installPhase = ''
> +      mkdir -p $out/bin
> +      cp btdu $out/bin/
> +    '';
> +
> +    postInstall = ''
> +      ${removeReferencesTo}/bin/remove-references-to -t ${stdenv.cc} $(readlink -f $out/lib/libdruntime-ldc-shared)

I will test right away!
