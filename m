From: "zhaofengli" <zhaofengli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] webrtc-audio-processing: Enable RISC-V
Date: Fri, 11 Jun 2021 19:13:36 +0000
Message-ID: <126566.rc650212493@nixpkgs.nixlore.dev>
In-Reply-To: <126566.rc649789018@nixpkgs.nixlore.dev>
References: <126566@nixpkgs.nixlore.dev> <126566.rc649789018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126566#discussion_r650212493
X-GitHub-Login: zhaofengli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/webrtc-audio-processing/default.nix b/pkgs/development/libraries/webrtc-audio-processing/default.nix
> @@ -8,6 +8,8 @@ stdenv.mkDerivation rec {
>      sha256 = "1gsx7k77blfy171b6g3m0k0s0072v6jcawhmx1kjs9w5zlwdkzd0";
>    };
>  
> +  patches = lib.optional stdenv.hostPlatform.isRiscV ./enable-riscv.patch;

Sure, let me apply it unconditionally. We cannot fetchpatch as we are shipping an ancient version of the package that cannot be updated yet (#112293). The proposed upstream patch does not apply as the file has been moved.
