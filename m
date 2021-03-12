From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maturinBuildHook: specify python interpreter
Date: Fri, 12 Mar 2021 07:20:08 +0000
Message-ID: <116001.rc592957524@nixpkgs.nixlore.dev>
In-Reply-To: <116001.patch.060c68e6aa68@nixpkgs.nixlore.dev>
References: <116001@nixpkgs.nixlore.dev> <116001.patch.060c68e6aa68@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116001#discussion_r592957524
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/hooks/maturin-build-hook.sh b/pkgs/build-support/rust/hooks/maturin-build-hook.sh
> @@ -19,6 +19,7 @@ maturinBuildHook() {
>          --target @rustTargetPlatformSpec@ \
>          --manylinux off \
>          --strip \
> +        --interpreter $(command -v python) \

I am not familiar enough with the Python machinery. @FRidh is `python` on `PATH` the interpreter of the build platform or the host platform in cross-compilation?

@rmcgibbo I mean true cross-compilation here, not compilation under AArch64 emulation, which is strictly not cross-compilation (I think).
