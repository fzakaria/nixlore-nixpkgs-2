From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] coqPackages_8_16.coq-lsp: init at 0.1.6+8.16
Date: Fri, 03 Feb 2023 11:02:30 +0000
Message-ID: <213397.rc1095677050@nixpkgs.nixlore.dev>
In-Reply-To: <213397.patch.ca97b34a972a@nixpkgs.nixlore.dev>
References: <213397@nixpkgs.nixlore.dev> <213397.patch.ca97b34a972a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213397#discussion_r1095677050
X-GitHub-Login: vbgl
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

Isn’t that very close to the default values of `buildPhase` and `installPhase`? If possible I’d prefer to avoid redefining them.
