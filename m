From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc9: 9.3.0 -> 9.4.0
Date: Mon, 25 Oct 2021 12:09:41 +0000
Message-ID: <142792.rc735535231@nixpkgs.nixlore.dev>
In-Reply-To: <142792.patch.81394b0ad82e@nixpkgs.nixlore.dev>
References: <142792@nixpkgs.nixlore.dev> <142792.patch.81394b0ad82e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142792#discussion_r735535231
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gcc/9/default.nix b/pkgs/development/compilers/gcc/9/default.nix
> @@ -63,17 +63,11 @@ with lib;
> [...]
> -      # Fix ICE: Max. number of generated reload insns per insn is achieved (90)
> -      #
> -      # https://gcc.gnu.org/bugzilla/show_bug.cgi?id=96796
> -      #
> -      # This patch can most likely be removed by a post 9.3.0-release.
> -      [ ./avoid-cycling-subreg-reloads.patch ]
> +    patches = []
>        ++ optional (targetPlatform != hostPlatform) ../libstdc++-target.patch

```suggestion
    patches = optional (targetPlatform != hostPlatform) ../libstdc++-target.patch
```
