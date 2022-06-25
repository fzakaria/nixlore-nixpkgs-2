From: "andrevmatos" <andrevmatos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] kde/plasma: 5.25.0 -> 5.25.1
Date: Sat, 25 Jun 2022 21:21:37 +0000
Message-ID: <178500.rc906725323@nixpkgs.nixlore.dev>
In-Reply-To: <178500.rc906723792@nixpkgs.nixlore.dev>
References: <178500@nixpkgs.nixlore.dev> <178500.rc906723792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178500#discussion_r906725323
X-GitHub-Login: andrevmatos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/kde/kdevelop/kdevelop.nix b/pkgs/applications/kde/kdevelop/kdevelop.nix
> @@ -1,21 +1,18 @@
> [...]
> -, libksysguard, konsole, llvmPackages, makeWrapper, kpurpose, boost
> +, libksysguard, konsole, llvmPackages_13, makeWrapper, kpurpose, boost
> +, qtwebengine, cppcheck
>  }:
>  
> +let
> +  llvmPackages = llvmPackages_13;
> +in

I tried it at first (to keep same interface as from the derivation before renaming), but its callPackage is in `kde/default.nix`, and since this is a newScope/function from `libsForQt5`, I couldn't find a `pkgs` reference there, so I had to hardcode the version. Also, couldn't find any other kde desktop/frameworks/gear package allowing overrides, to use as example. If you can point me to some reference, I'll be happy to implement it.
