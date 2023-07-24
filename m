From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jackass: init at v0.2.3
Date: Mon, 24 Jul 2023 19:28:30 +0000
Message-ID: <241989.rc1272665279@nixpkgs.nixlore.dev>
In-Reply-To: <241989.r1544121190@nixpkgs.nixlore.dev>
References: <241989@nixpkgs.nixlore.dev> <241989.r1544121190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241989#discussion_r1272665279
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/jackass/default.nix b/pkgs/applications/audio/jackass/default.nix
> @@ -0,0 +1,60 @@
> [...]
> +    };
> +    installPhase = ''
> +      cp -r . $out
> +    '';
> +  };
> +
> +in
> +stdenv.mkDerivation rec {

I think we should use the `finalAttrs` pattern here.

Let me share a couple of useful links regarding this:

1. History: https://discourse.nixos.org/t/avoid-rec-expresions-in-nixpkgs/8293
2. Documentation: https://nixos.org/manual/nixpkgs/unstable/#mkderivation-recursive-attributes
3. Recent example of implementation: https://github.com/NixOS/nixpkgs/compare/17f96f7b978e61576cfe16136eb418f74fab9952..9e6ea843e473d34d4f379b8b0d8ef0425a06defe
