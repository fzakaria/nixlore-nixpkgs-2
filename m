From: "AtilaSaraiva" <AtilaSaraiva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] btdu: init at 0.3.1
Date: Sun, 06 Feb 2022 15:25:05 +0000
Message-ID: <157197.rc800194829@nixpkgs.nixlore.dev>
In-Reply-To: <157197.rc800192997@nixpkgs.nixlore.dev>
References: <157197@nixpkgs.nixlore.dev> <157197.rc800192997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157197#discussion_r800194829
X-GitHub-Login: AtilaSaraiva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/btdu/default.nix b/pkgs/tools/misc/btdu/default.nix
> @@ -0,0 +1,76 @@
> [...]
> +      cd ${pname}-${version}
> +      HOME="../home" dub --skip-registry=all build -b release
> +    '';
> +
> +    installPhase = ''
> +      mkdir -p $out/bin
> +      cp btdu $out/bin/
> +    '';

Oh I didn't know that haha. Although I don't see anything to put on the preInstall hook, except in the case u want the buildPhase to be a preInstall hook. I will add the postInstall hook nevertheless.

Should I add the runHook even though the preInstall phase was not described?
