From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] phpExtensions.relay: init at 0.6.3
Date: Mon, 24 Apr 2023 18:00:07 +0000
Message-ID: <227753.rc1175620683@nixpkgs.nixlore.dev>
In-Reply-To: <227753.patch.c554c3519745@nixpkgs.nixlore.dev>
References: <227753@nixpkgs.nixlore.dev> <227753.patch.c554c3519745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227753#discussion_r1175620683
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/php-packages/relay/default.nix b/pkgs/development/php-packages/relay/default.nix
> @@ -0,0 +1,99 @@
> [...]
> +  src = builtins.fetchTarball {
> +    url = "https://builds.r2.relay.so/v${version}/relay-v${version}-php"
> +      + phpVersion + "-" + variation.platform + ".tar.gz";
> +    sha256 = variation.hashes.${phpVersion} or (throw "Unsupported PHP version for relay ${phpVersion} on ${system}");
> +  };
> +  nativeBuildInputs = if stdenv.isDarwin then [ ] else [ autoPatchelfHook ];
> +  buildInputs = [ openssl zstd lz4 ];
> +  installPhase = ''

When overriding `installPhase`, you should also provide `runHook preInstall` and `runHook postInstall`. Though, in this case, it is better to rely on the default `installPhase`. See <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md> for more info.
