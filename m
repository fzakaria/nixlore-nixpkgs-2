From: "SuperSamus" <SuperSamus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] citra: refactor & update
Date: Fri, 08 Apr 2022 10:57:13 +0000
Message-ID: <156525.rc845994987@nixpkgs.nixlore.dev>
In-Reply-To: <156525.patch.4f0696a7e43f@nixpkgs.nixlore.dev>
References: <156525@nixpkgs.nixlore.dev> <156525.patch.4f0696a7e43f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156525#discussion_r845994987
X-GitHub-Login: SuperSamus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/emulators/citra/base.nix b/pkgs/misc/emulators/citra/base.nix
> @@ -0,0 +1,80 @@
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
