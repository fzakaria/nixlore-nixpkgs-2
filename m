From: "Gerg-L" <Gerg-L@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/direnv: init
Date: Thu, 06 Jul 2023 12:22:28 +0000
Message-ID: <241528.rc1254359770@nixpkgs.nixlore.dev>
In-Reply-To: <241528.rc1254325148@nixpkgs.nixlore.dev>
References: <241528@nixpkgs.nixlore.dev> <241528.rc1254325148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241528#discussion_r1254359770
X-GitHub-Login: Gerg-L
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/direnv.nix b/nixos/modules/programs/direnv.nix
> @@ -0,0 +1,112 @@
> [...]
> +      '';
> +    };
> +    nix.settings = lib.mkIf cfg.persistDerivations {
> +      keep-outputs = true;
> +      keep-derivations = true;
> +    };
> +    environment = {
> +      systemPackages = [pkgs.direnv];

No need with this strategy it can just be sourced directly in the direnvrc
