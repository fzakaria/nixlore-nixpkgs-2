From: "TredwellGit" <TredwellGit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] chromium: build with upstream llvm & PGO
Date: Thu, 12 Nov 2020 16:15:59 +0000
Message-ID: <101786.rc522230588@nixpkgs.nixlore.dev>
In-Reply-To: <101786.patch.1beefa32e7cf@nixpkgs.nixlore.dev>
References: <101786@nixpkgs.nixlore.dev> <101786.patch.1beefa32e7cf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101786#discussion_r522230588
X-GitHub-Login: TredwellGit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/chromium/default.nix b/pkgs/applications/networking/browsers/chromium/default.nix
> @@ -22,15 +22,20 @@
> [...]
> +
> +  llvmPackages = llvmPackages_11.override {
> +    buildLlvmTools = llvmPackages.tools;
> +    targetLlvmLibraries = llvmPackages.libraries;
> +    buildOverride = upstream-info.deps.clang;
> +  };
> +
>    stdenv = llvmPackages.stdenv;

I probably should have set `stdenv = llvmPackages.lldClang.stdenv` in https://github.com/NixOS/nixpkgs/pull/101467. Maybe it would be good to include?
