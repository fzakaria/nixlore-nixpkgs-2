From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] coqPackages_8_16.coq-lsp: init at 0.1.6+8.16
Date: Wed, 22 Feb 2023 08:25:08 +0000
Message-ID: <213397.rc1113981878@nixpkgs.nixlore.dev>
In-Reply-To: <213397.rc1095677050@nixpkgs.nixlore.dev>
References: <213397@nixpkgs.nixlore.dev> <213397.rc1095677050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213397#discussion_r1113981878
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/coq-modules/coq-lsp/default.nix b/pkgs/development/coq-modules/coq-lsp/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +  '';
> +
> +  installPhase = ''
> +    runHook preInstall
> +    dune install --prefix $out ${pname}
> +    runHook postInstall
> +  '';
> +

I updated the expression to use the default `buildPhase`, but I can't do the same with `installPhase` because it tries to install `$out/lib/coq` which is not present in coq-lsp
https://github.com/NixOS/nixpkgs/blob/be1950af0b7732ea7ef53634ef94a64956424ed3/pkgs/build-support/coq/default.nix#L119-L122
