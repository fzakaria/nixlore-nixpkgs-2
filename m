From: "ckiee" <ckiee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pkgs.formats: Add libconfig format generator
Date: Tue, 15 Aug 2023 12:01:08 +0000
Message-ID: <246115.rc1294504319@nixpkgs.nixlore.dev>
In-Reply-To: <246115.rc1293680288@nixpkgs.nixlore.dev>
References: <246115@nixpkgs.nixlore.dev> <246115.rc1293680288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246115#discussion_r1294504319
X-GitHub-Login: ckiee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/pkgs-lib/formats/libconfig/default.nix b/pkgs/pkgs-lib/formats/libconfig/default.nix
> @@ -0,0 +1,68 @@
> [...]
> +      pkgs.runCommandLocal name
> +        {
> +          json = builtins.toJSON value;
> +          passAsFile = [ "json" ];
> +        } ''
> +        < $jsonPath ${generator}/bin/libconfig-generator > "$out"
> +      '';
> +  };

That seems to be based on the assumption of a large input, which I hadn't considered. I think correctness still comes first though.
