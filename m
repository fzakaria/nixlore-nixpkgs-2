From: "ashleyghooper" <ashleyghooper@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] etlegacy: init at 2.81.1
Date: Sun, 02 Apr 2023 23:29:55 +0000
Message-ID: <222633.rc1155392565@nixpkgs.nixlore.dev>
In-Reply-To: <222633.rc1148462389@nixpkgs.nixlore.dev>
References: <222633@nixpkgs.nixlore.dev> <222633.rc1148462389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222633#discussion_r1155392565
X-GitHub-Login: ashleyghooper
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

Hi @teto, with some help from the folks on discord I was able to refactor the package to use a single `stdenv.mkderivation`. I have now pushed the updated version to my fork so it's active for this PR.
