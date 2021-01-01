From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Refactor gccForLibs so gcc isn't inadvertently compiled
Date: Fri, 01 Jan 2021 02:42:30 +0000
Message-ID: <100686.rc550721736@nixpkgs.nixlore.dev>
In-Reply-To: <100686.patch.bffe6185d5fa@nixpkgs.nixlore.dev>
References: <100686@nixpkgs.nixlore.dev> <100686.patch.bffe6185d5fa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100686#discussion_r550721736
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -10904,15 +10904,16 @@ in
> [...]
>        then gcc6.cc
>      else if stdenv.targetPlatform == stdenv.hostPlatform && targetPackages.stdenv.cc.isGNU
>      # Can only do this is in the native case, otherwise we might get infinite
>      # recursion if `targetPackages.stdenv.cc.cc` itself uses `gccForLibs`.
>        then targetPackages.stdenv.cc.cc
> -    else gcc.cc;
> +    else gcc.cc
> +  else null;

I think this is causing the eval error. The package should never be null.
