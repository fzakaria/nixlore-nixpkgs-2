From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] astc-encoder: init at 2.5
Date: Sat, 10 Apr 2021 15:08:01 +0000
Message-ID: <119018.rc611056012@nixpkgs.nixlore.dev>
In-Reply-To: <119018.patch.d94462e97be8@nixpkgs.nixlore.dev>
References: <119018@nixpkgs.nixlore.dev> <119018.patch.d94462e97be8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119018#discussion_r611056012
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/astc-encoder/default.nix b/pkgs/tools/graphics/astc-encoder/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +
> +  nativeBuildInputs = [ cmake ];
> +
> +  # Built with CMake flags from https://github.com/ARM-software/astc-encoder/blob/main/Docs/Building.md
> +  # NEEDHELP: set the correct flags for the target architecture (arm etc.)
> +  cmakeFlags = [
> +    "-DCMAKE_BUILD_TYPE=Release"
> +    "-DISA_AVX2=ON" "-DISA_SSE41=ON" "-DISA_SSE2=ON"

```suggestion
    "-DISA_AVX2=ON"
    "-DISA_SSE41=ON"
    "-DISA_SSE2=ON"
```

avx can be detected with ``enableAVX2 ? stdenv.hostPlatform.avx2Support``
