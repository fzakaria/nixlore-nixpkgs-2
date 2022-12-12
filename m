From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] llvmPackages_14: Fix build on aarch64-linux
Date: Mon, 12 Dec 2022 23:53:25 +0000
Message-ID: <201485.rc1046528590@nixpkgs.nixlore.dev>
In-Reply-To: <201485.patch.9ed661d3574f@nixpkgs.nixlore.dev>
References: <201485@nixpkgs.nixlore.dev> <201485.patch.9ed661d3574f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201485#discussion_r1046528590
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -14749,6 +14749,8 @@ with pkgs;
>      buildLlvmTools = buildPackages.llvmPackages_14.tools;
>      targetLlvmLibraries = targetPackages.llvmPackages_14.libraries or llvmPackages_14.libraries;
>      targetLlvm = targetPackages.llvmPackages_14.llvm or llvmPackages_14.llvm;
> +  } // lib.optionalAttrs (stdenv.hostPlatform.isAarch64 && stdenv.hostPlatform.isLinux && buildPackages.stdenv.cc.isGNU) {
> +    stdenv = gcc11Stdenv;

https://github.com/NixOS/nixpkgs/issues/108305
