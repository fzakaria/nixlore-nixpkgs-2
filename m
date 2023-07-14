From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] waylogout: init at unstable-2023-06-09
Date: Fri, 14 Jul 2023 07:09:37 +0000
Message-ID: <242774.rc1263382624@nixpkgs.nixlore.dev>
In-Reply-To: <242774.patch.b5546fd25b4e@nixpkgs.nixlore.dev>
References: <242774@nixpkgs.nixlore.dev> <242774.patch.b5546fd25b4e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242774#discussion_r1263382624
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/wayland/waylogout/default.nix b/pkgs/tools/wayland/waylogout/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +, wayland-protocols
> +, libxkbcommon
> +, cairo
> +, gdk-pixbuf
> +, scdoc
> +}:
> +
> +stdenv.mkDerivation rec {

I think we should use the `finalAttrs` pattern here.

Let me share a couple of useful links regarding this:

1. History: https://discourse.nixos.org/t/avoid-rec-expresions-in-nixpkgs/8293
2. Documentation: https://nixos.org/manual/nixpkgs/unstable/#mkderivation-recursive-attributes
3. Recent example of implementation: https://github.com/NixOS/nixpkgs/compare/17f96f7b978e61576cfe16136eb418f74fab9952..9e6ea843e473d34d4f379b8b0d8ef0425a06defe
