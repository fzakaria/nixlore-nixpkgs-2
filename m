From: "roosemberth" <roosemberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] unvanquished: init at 0.52.0
Date: Sat, 10 Apr 2021 06:42:07 +0000
Message-ID: <118921.rc611006303@nixpkgs.nixlore.dev>
In-Reply-To: <118921.patch.758c87007c97@nixpkgs.nixlore.dev>
References: <118921@nixpkgs.nixlore.dev> <118921.patch.758c87007c97@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118921#discussion_r611006303
X-GitHub-Login: roosemberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/unvanquished/default.nix b/pkgs/games/unvanquished/default.nix
> @@ -0,0 +1,156 @@
> [...]
> +
> +  preload = stdenv.mkDerivation {
> +    name = "nix-preload-for-unvanquished-nacl";
> +    buildCommand = ''
> +      mkdir $out/etc -p
> +      echo ${gcc.cc.lib}/lib/libstdc++.so.6 > $out/etc/ld-nix.so.preload
> +    '';
> +  };

Maybe rename `preload` to `gcc-preload-for-unvanquished-nacl`?

Please add `gcc.cc.lib` to `propagatedBuildInputs` and remove it from line 51 (so `targetPkgs = pkgs: [ gcc-preload-for-unvanquished ];`).
