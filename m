From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] php.packages.phive: init at 0.15.0
Date: Sun, 13 Mar 2022 14:14:51 +0000
Message-ID: <163986.rc825454831@nixpkgs.nixlore.dev>
In-Reply-To: <163986.patch.a6aceda140cd@nixpkgs.nixlore.dev>
References: <163986@nixpkgs.nixlore.dev> <163986.patch.a6aceda140cd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163986#discussion_r825454831
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/php-packages/phive/default.nix b/pkgs/development/php-packages/phive/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +  };
> +
> +  dontUnpack = true;
> +
> +  nativeBuildInputs = [ makeWrapper ];
> +
> +  installPhase = ''
> +    mkdir -p $out/bin

When overriding `installPhase`, you should also provide `runHook preInstall` and `runHook postInstall`. See <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md> for more info.
