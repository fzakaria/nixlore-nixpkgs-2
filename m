From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] LottieConverter: init at r0.1.1 & rlottie: init at v0.1
Date: Mon, 10 Aug 2020 10:49:14 +0000
Message-ID: <94197.rc467823794@nixpkgs.nixlore.dev>
In-Reply-To: <94197.patch.a8a7185795f4@nixpkgs.nixlore.dev>
References: <94197@nixpkgs.nixlore.dev> <94197.patch.a8a7185795f4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94197#discussion_r467823794
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/lottieconverter/default.nix b/pkgs/tools/misc/lottieconverter/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +    rev = "r${version}";
> +    hash = "sha256:11dribhqbb6rdrbr86a9sk9iwyv6097xazp31srwv3knl23v60cl";
> +  };
> +
> +  nativeBuildInputs = [ rlottie libpng zlib ];
> +
> +  buildPhase = ''
> +    make CONF=Release

When overriding `BuildPhase`, you should also provide `runHook preBuild` and `runHook postBuild`. Though, in this case, it is better to rely on the default `buildPhase` and just set `makeFlags = [ "CONF=Release" ];`.
