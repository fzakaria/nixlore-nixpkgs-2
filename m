From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nixpkgs: make `nixpkgs.config` mergeable
Date: Thu, 13 Oct 2022 06:20:18 +0000
Message-ID: <194207.rc994201879@nixpkgs.nixlore.dev>
In-Reply-To: <194207.rc991142685@nixpkgs.nixlore.dev>
References: <194207@nixpkgs.nixlore.dev> <194207.rc991142685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194207#discussion_r994201879
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/config.nix b/pkgs/top-level/config.nix
> @@ -131,10 +143,26 @@ let
> [...]
> +      '';
> +    };
> +
> +    perlPackageOverrides = mkOption {
> +      default = const {};
> +      type = overrideFnType;
> +      description = lib.mdDoc ''
> +        **Deprecated.** Use `overlays` instead!

I only added it because it was in the nixpkgs module. The only other reference I could find was in the perl expression itself.
