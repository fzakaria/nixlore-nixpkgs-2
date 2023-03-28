From: "hesiod" <hesiod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cctag: init at 1.0.3
Date: Tue, 28 Mar 2023 21:34:23 +0000
Message-ID: <216402.rc1151173896@nixpkgs.nixlore.dev>
In-Reply-To: <216402.rc1140921265@nixpkgs.nixlore.dev>
References: <216402@nixpkgs.nixlore.dev> <216402.rc1140921265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216402#discussion_r1151173896
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/cctag/default.nix b/pkgs/development/libraries/cctag/default.nix
> @@ -0,0 +1,64 @@
> [...]
> +    "-DCCTAG_ENABLE_SIMD_AVX2=${if avx2Support then "ON" else "OFF"}"
> +
> +    "-DCCTAG_BUILD_TESTS=ON"
> +    "-DCCTAG_BUILD_APPS=OFF"
> +  ];
> +
> +  patches = [
> +    ./cmake-install-include-dir.patch

I'm not sure how upstreamable the patch is since I'm not sure if upstream's use of $<INSTALL_PREFIX> in generally OK here (i.e. whether this is a Nix-specific issue). Therefore I'm not looking into upstreaming the patch for now
