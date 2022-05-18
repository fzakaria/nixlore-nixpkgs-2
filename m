From: "SuperSamus" <SuperSamus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] citra: rename to citra-nightly, init citra-canary
Date: Wed, 18 May 2022 06:48:14 +0000
Message-ID: <173433.rc875526235@nixpkgs.nixlore.dev>
In-Reply-To: <173433.patch.4dd8c9218ef9@nixpkgs.nixlore.dev>
References: <173433@nixpkgs.nixlore.dev> <173433.patch.4dd8c9218ef9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173433#discussion_r875526235
X-GitHub-Login: SuperSamus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/citra/generic.nix b/pkgs/applications/emulators/citra/generic.nix
> @@ -0,0 +1,119 @@
> [...]
> +
> +  cmakeFlags = [
> +    "-DBUILD_SHARED_LIBS=OFF"
> +    "-DCITRA_ENABLE_COMPATIBILITY_REPORTING=ON"
> +    "-DCITRA_USE_BUNDLED_FFMPEG=OFF"
> +    "-DCITRA_USE_BUNDLED_QT=OFF"
> +    "-DCITRA_USE_BUNDLED_SDL2=OFF"
> +    "-DDYNARMIC_ENABLE_CPU_FEATURE_DETECTION=OFF"

Is this necessary?
I gave a quick look at Dynarmic's source code, [it seems like](https://github.com/merryhime/dynarmic/blob/644172477eaf0d822178cb7e96c62b75caa96573/src/dynarmic/backend/x64/block_of_code.cpp#L78) CPU feature detection is done at runtime, not compile time.
