From: "bobrik" <bobrik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] go: default to 1.16, use binary bootstrap for all platforms
Date: Tue, 16 Feb 2021 20:58:54 +0000
Message-ID: <113230.rc577133280@nixpkgs.nixlore.dev>
In-Reply-To: <113230.rc577117690@nixpkgs.nixlore.dev>
References: <113230@nixpkgs.nixlore.dev> <113230.rc577117690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113230#discussion_r577133280
X-GitHub-Login: bobrik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/go/bootstrap.nix b/pkgs/development/compilers/go/bootstrap.nix
> @@ -1,17 +1,15 @@
> [...]
> -    };
> -  }
> -else
> -  callPackage ./1.4.nix {
> -    inherit Security;
> +{ callPackage }:
> +callPackage ./binary.nix {
> +  version = "1.13";

Oops, fixed.
