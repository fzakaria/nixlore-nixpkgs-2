From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/dconf: support generating from attrs
Date: Tue, 13 Jun 2023 00:47:24 +0000
Message-ID: <234615.rc1227382990@nixpkgs.nixlore.dev>
In-Reply-To: <234615.patch.038d78d4ce9f@nixpkgs.nixlore.dev>
References: <234615@nixpkgs.nixlore.dev> <234615.patch.038d78d4ce9f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234615#discussion_r1227382990
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/dconf.nix b/nixos/modules/programs/dconf.nix
> @@ -1,55 +1,174 @@
> [...]
> -      ${pkgs.dconf}/bin/dconf update $out/db
> -    '';
> -  };
> +
> +  # Compile keyfiles to Dconf DB
> +  compileDconfDb = dir: pkgs.runCommand "dconf-db"
> +    {
> +      nativeBuildInputs = [ pkgs.dconf ];

Use `(lib.getBin pkgs.dconf)` so that the NixOS module does not pull in `dev` and other unnecessary outputs.
