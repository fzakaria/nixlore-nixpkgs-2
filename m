From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lexmark-aex: init at 1.0
Date: Wed, 27 Sep 2023 09:20:20 +0000
Message-ID: <257224.rc1338320322@nixpkgs.nixlore.dev>
In-Reply-To: <257224.patch.145f7181aad5@nixpkgs.nixlore.dev>
References: <257224@nixpkgs.nixlore.dev> <257224.patch.145f7181aad5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257224#discussion_r1338320322
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/le/lexmark-aex/package.nix b/pkgs/by-name/le/lexmark-aex/package.nix
> @@ -0,0 +1,76 @@
> [...]
> +      install -Dm755 "${libdir}/$i" "$out/lib/cups/filter/$i"
> +    done
> +
> +    # Install PPD.
> +    install -Dm 0644 -t $out/share/cups/model/Lexmark *.ppd
> +
> +    cd ..
> +    runHook postInstall

cd-ing into a dir is kinda meh and usually the preferred thing is to just write the full paths or to set a env var and prefix the paths with it
