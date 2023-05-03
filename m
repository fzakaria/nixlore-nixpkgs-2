From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] llvmPackages_16: init
Date: Wed, 03 May 2023 21:52:40 +0000
Message-ID: <223282.rc1184326914@nixpkgs.nixlore.dev>
In-Reply-To: <223282.rc1161086890@nixpkgs.nixlore.dev>
References: <223282@nixpkgs.nixlore.dev> <223282.rc1161086890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223282#discussion_r1184326914
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -15513,6 +15521,13 @@ with pkgs;
>      targetLlvm = targetPackages.llvmPackages_15.llvm or llvmPackages_15.llvm;
>    }));
>  
> +  llvmPackages_16 = recurseIntoAttrs (callPackage ../development/compilers/llvm/16 ({
> +    inherit (stdenvAdapters) overrideCC;
> +    buildLlvmTools = buildPackages.llvmPackages_16.tools;
> +    targetLlvmLibraries = targetPackages.llvmPackages_15.libraries or llvmPackages_16.libraries;

Apparently this is already fixed now -> marking as resolved. Thanks for this catch :)
