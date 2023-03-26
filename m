From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] etlegacy: init at 2.81.1
Date: Sun, 26 Mar 2023 02:10:47 +0000
Message-ID: <222633.rc1148462389@nixpkgs.nixlore.dev>
In-Reply-To: <222633.patch.193816c52ebe@nixpkgs.nixlore.dev>
References: <222633@nixpkgs.nixlore.dev> <222633.patch.193816c52ebe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222633#discussion_r1148462389
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/etlegacy/default.nix b/pkgs/games/etlegacy/default.nix
> @@ -0,0 +1,127 @@
> [...]
> +      homepage = "https://etlegacy.com";
> +      platforms = [ "i686-linux" "x86_64-linux" ];
> +      license = licenses.gpl3;
> +      maintainers = with maintainers; [ ashleyghooper ];
> +    };
> +  };
> +in runCommand pkgname { buildInputs = [ makeWrapper ]; } ''
> +  BIN=$out/bin

why not merge this in the "gamedir" derivation ? this would expose gamedir derivation so that users can override it, which is currently not possible
