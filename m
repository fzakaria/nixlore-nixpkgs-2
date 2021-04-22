From: "ericdallo" <ericdallo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] graalvmce: 21.0.0 -> 21.2.0
Date: Thu, 22 Apr 2021 02:51:08 +0000
Message-ID: <120072.rc618044107@nixpkgs.nixlore.dev>
In-Reply-To: <120072.rc617985052@nixpkgs.nixlore.dev>
References: <120072@nixpkgs.nixlore.dev> <120072.rc617985052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120072#discussion_r618044107
X-GitHub-Login: ericdallo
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

even if linux works?
The change on this PR is that this new version of graalvm doesn't support darwin anymore for java8 but it supports for java11 and both for linux
