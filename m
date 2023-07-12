From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixpkgs/NixOS manuals: devmode feature
Date: Wed, 12 Jul 2023 19:16:28 +0000
Message-ID: <243062.rc1261628423@nixpkgs.nixlore.dev>
In-Reply-To: <243062.patch.a064709342b6@nixpkgs.nixlore.dev>
References: <243062@nixpkgs.nixlore.dev> <243062.patch.a064709342b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243062#discussion_r1261628423
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/shell.nix b/nixos/doc/manual/shell.nix
> @@ -0,0 +1,18 @@
> [...]
> +    config = {};
> +    overlays = [];
> +  };
> +
> +  web-devmode = import ../../../pkgs/tools/nix/web-devmode.nix {
> +    inherit pkgs;
> +    buildCommand = "nix-build ../../release.nix -A manualHTML.${builtins.currentSystem} --out-link $out_link";
> +    outputPath = "share/doc/nixos";

why not deduplicate this for nixos as well?
