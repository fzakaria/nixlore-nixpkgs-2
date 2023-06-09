From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] faq: init at unstable-2022-01-09
Date: Fri, 09 Jun 2023 17:35:58 +0000
Message-ID: <170286.rc1224580087@nixpkgs.nixlore.dev>
In-Reply-To: <170286.patch.b6defcaf9591@nixpkgs.nixlore.dev>
References: <170286@nixpkgs.nixlore.dev> <170286.patch.b6defcaf9591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170286#discussion_r1224580087
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/faq/default.nix b/pkgs/development/tools/faq/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +
> +  buildPhase = ''
> +    export NIX_LDFLAGS="$NIX_LDFLAGS -L${pkgs.jq.lib}/lib -L${pkgs.oniguruma}/lib"
> +    cp ${pkgs.jq.dev}/include/*.h ./internal/jq
> +    make build
> +  '';
> +
> +  # Otherwise it depends on 'getGoDirs', which is normally set in buildPhase

Could you explain this a bit further?
