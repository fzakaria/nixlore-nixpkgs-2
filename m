From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dnf5: init at 5.0.15
Date: Fri, 14 Jul 2023 16:38:21 +0000
Message-ID: <243437.rc1263929293@nixpkgs.nixlore.dev>
In-Reply-To: <243437.patch.eb5117f4083a@nixpkgs.nixlore.dev>
References: <243437@nixpkgs.nixlore.dev> <243437.patch.eb5117f4083a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243437#discussion_r1263929293
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/dnf5/default.nix b/pkgs/tools/package-management/dnf5/default.nix
> @@ -0,0 +1,95 @@
> [...]
> +, sqlite
> +, systemd
> +, toml11
> +, zchunk
> +}:
> +
> +
> +stdenv.mkDerivation rec {

I think we should use the `finalAttrs` pattern here.

Since this is your first PR, let me share a couple of useful links regarding this:

1. History: https://discourse.nixos.org/t/avoid-rec-expresions-in-nixpkgs/8293
2. Documentation: https://nixos.org/manual/nixpkgs/unstable/#mkderivation-recursive-attributes
3. Recent example of implementation: https://github.com/NixOS/nixpkgs/compare/17f96f7b978e61576cfe16136eb418f74fab9952..9e6ea843e473d34d4f379b8b0d8ef0425a06defe
