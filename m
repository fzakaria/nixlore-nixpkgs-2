From: "3541" <3541@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] llvmPackages_16: init
Date: Sat, 08 Apr 2023 09:05:34 +0000
Message-ID: <223282.rc1161086890@nixpkgs.nixlore.dev>
In-Reply-To: <223282.patch.46d395e1df1a@nixpkgs.nixlore.dev>
References: <223282@nixpkgs.nixlore.dev> <223282.patch.46d395e1df1a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223282#discussion_r1161086890
X-GitHub-Login: 3541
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

Should this be 16, rather than 15?
