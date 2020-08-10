From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] LottieConverter: init at r0.1.1 & rlottie: init at v0.1
Date: Mon, 10 Aug 2020 12:38:59 +0000
Message-ID: <94197.rc467874062@nixpkgs.nixlore.dev>
In-Reply-To: <94197.patch.a8a7185795f4@nixpkgs.nixlore.dev>
References: <94197@nixpkgs.nixlore.dev> <94197.patch.a8a7185795f4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94197#discussion_r467874062
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/lottieconverter/default.nix b/pkgs/tools/misc/lottieconverter/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +    hash = "sha256-lAGzh6B2js2zDuN+1U8CZnse09RJGZRXbtmsheGKuYU=";
> +  };
> +
> +  nativeBuildInputs = [ libpng rlottie zlib ];
> +  makeFlags = [ "CONF=Release" ];
> +
> +  installPhase = ''
> +    mkdir -p $out/bin

When overriding `installPhase`, you should also provide `runHook preInstall` and `runHook postInstall`.
