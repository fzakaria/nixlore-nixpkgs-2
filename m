From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/howdy: init
Date: Sat, 04 Mar 2023 23:19:13 +0000
Message-ID: <216245.rc1125572130@nixpkgs.nixlore.dev>
In-Reply-To: <216245.patch.c29b9ef82a8d@nixpkgs.nixlore.dev>
References: <216245@nixpkgs.nixlore.dev> <216245.patch.c29b9ef82a8d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216245#discussion_r1125572130
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/howdy/default.nix b/nixos/modules/services/security/howdy/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +          `services.linux-enable-ir-emitter` for enabling the IR emitter support.
> +        '';
> +      };
> +
> +      package = mkPackageOptionMD pkgs "howdy" { };
> +
> +      settings = mkOption {
> +        type = mapAttrsRecursive (name: mkDefault) (import ./config.nix);

the type how had was correct, it's the `default` value that causes problems
