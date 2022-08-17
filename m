From: "jiegec" <jiegec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] krunvm: add support for darwin
Date: Wed, 17 Aug 2022 05:32:41 +0000
Message-ID: <187003.rc947466077@nixpkgs.nixlore.dev>
In-Reply-To: <187003.rc947458202@nixpkgs.nixlore.dev>
References: <187003@nixpkgs.nixlore.dev> <187003.rc947458202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187003#discussion_r947466077
X-GitHub-Login: jiegec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libkrunfw/default.nix b/pkgs/development/libraries/libkrunfw/default.nix
> @@ -44,6 +51,7 @@ stdenv.mkDerivation rec {
>      homepage = "https://github.com/containers/libkrunfw";
>      license = with licenses; [ lgpl2Only lgpl21Only ];
>      maintainers = with maintainers; [ nickcao ];
> -    platforms = [ "x86_64-linux" "aarch64-linux" ];
> +    broken = stdenv.isDarwin && stdenv.isx86_64;

Yes @ https://github.com/containers/krunvm/blob/main/README.md:


Supported platforms:
Linux/KVM on x86_64.
Linux/KVM on AArch64.
macOS/Hypervisor.framework on ARM64.
