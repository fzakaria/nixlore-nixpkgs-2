From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] WIP: android: Fix prebuilt toolchain
Date: Sun, 21 Mar 2021 15:22:01 +0000
Message-ID: <113122.rc598295271@nixpkgs.nixlore.dev>
In-Reply-To: <113122.rc598137681@nixpkgs.nixlore.dev>
References: <113122@nixpkgs.nixlore.dev> <113122.rc598137681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113122#discussion_r598295271
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/androidndk-pkgs/androidndk-pkgs.nix b/pkgs/development/androidndk-pkgs/androidndk-pkgs.nix
> @@ -48,35 +48,52 @@ let
> [...]
> +    installPhase = ''
> +      ${androidndk}/libexec/android-sdk/ndk-bundle/build/tools/make-standalone-toolchain.sh --arch=${targetInfo.arch} --install-dir=$out/toolchain --platform=${sdkVer} --force
> +      ln -vfs $out/toolchain/sysroot/usr/lib $out/lib
> +      ln -s $out/toolchain/sysroot/usr/lib/${targetInfo.triple}/*.so $out/lib/
> +      ln -s $out/toolchain/sysroot/usr/lib/${targetInfo.triple}/*.a $out/lib/
> +      chmod +w $out/lib/*
> +      ln -s $out/toolchain/sysroot/usr/lib/${targetInfo.triple}/${sdkVer}/*.so $out/lib/
> +      ln -s $out/toolchain/sysroot/usr/lib/${targetInfo.triple}/${sdkVer}/*.o $out/lib/

Yeah, Maybe run the toolchain script in both and only install certain things in one, and other things in the other.
