From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] graalvmce: 21.0.0 -> 21.2.0
Date: Thu, 22 Apr 2021 00:42:10 +0000
Message-ID: <120072.rc617985052@nixpkgs.nixlore.dev>
In-Reply-To: <120072.patch.5cdbd94cf945@nixpkgs.nixlore.dev>
References: <120072@nixpkgs.nixlore.dev> <120072.patch.5cdbd94cf945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120072#discussion_r617985052
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -10850,9 +10850,12 @@ in
> [...]
>  
> -  inherit (callPackages ../development/compilers/graalvm/community-edition.nix {
> +  graalvm-ce-pkgs = callPackages ../development/compilers/graalvm/community-edition.nix {
>      inherit (darwin.apple_sdk.frameworks) Foundation;
> -  }) graalvm8-ce graalvm11-ce;
> +  };
> +
> +  graalvm8-ce = if stdenv.isLinux then graalvm-ce-pkgs.graalvm8-ce else null;

That is not allowed because packages can never be null. Please mark it broken instead.
