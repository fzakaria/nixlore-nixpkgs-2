From: "malbarbo" <malbarbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mozart2: use default jdk and add mozart2WithGui derivation.
Date: Mon, 20 Jun 2022 11:52:23 +0000
Message-ID: <176892.rc901578700@nixpkgs.nixlore.dev>
In-Reply-To: <176892.rc897120418@nixpkgs.nixlore.dev>
References: <176892@nixpkgs.nixlore.dev> <176892.rc897120418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176892#discussion_r901578700
X-GitHub-Login: malbarbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/mozart/default.nix b/pkgs/development/compilers/mozart/default.nix
> @@ -1,91 +1,31 @@
> [...]
> -, llvmPackages_5
> -, gmp
>  , emacs
> -, jre_headless
> -, tcl
> -, tk
> +, makeWrapper
> +, installDesktop ? false

The downsize is that the desktop file is non functional for mozart with emacs-nox (a tty is not provided when an application is launched via desktop file). I think it is not a good idea to provide a non working desktop file (the same is true for mozart2-unwrapped).
