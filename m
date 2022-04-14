From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bionic_prebuilt: add x86_64 support
Date: Thu, 14 Apr 2022 08:24:59 +0000
Message-ID: <168585.rc850206184@nixpkgs.nixlore.dev>
In-Reply-To: <168585.rc850089121@nixpkgs.nixlore.dev>
References: <168585@nixpkgs.nixlore.dev> <168585.rc850089121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168585#discussion_r850206184
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/bionic-prebuilt/default.nix b/pkgs/os-specific/linux/bionic-prebuilt/default.nix
> @@ -4,23 +4,35 @@
> [...]
>  
> -  prebuilt_crt = fetchzip {
> +  prebuilt_crt = if stdenv.targetPlatform.isAarch64 then (fetchzip {
>      url =  "https://android.googlesource.com/platform/prebuilts/gcc/linux-x86/aarch64/aarch64-linux-android-4.9/+archive/98dce673ad97a9640c5d90bbb1c718e75c21e071/lib/gcc/aarch64-linux-android/4.9.x.tar.gz";
>      sha256 = "sha256-LLD2OJi78sNN5NulOsJZl7Ei4F1EUYItGG6eUsKWULc=";
>      stripRoot = false;
> -  };
> +  }) else (fetchzip {

Oops, that's not what I meant. I meant, we don't want to unconditionally do an `else`, but rather `else if x86_64`. Then it's clearer that other architectures are unsupported.
