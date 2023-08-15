From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pkgs.formats: Add libconfig format generator
Date: Tue, 15 Aug 2023 12:20:04 +0000
Message-ID: <246115.rc1294523329@nixpkgs.nixlore.dev>
In-Reply-To: <246115.rc1293680288@nixpkgs.nixlore.dev>
References: <246115@nixpkgs.nixlore.dev> <246115.rc1293680288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246115#discussion_r1294523329
X-GitHub-Login: h7x4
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

I guess I can add it to the `checkPhase`, so people can override the `dontCheck` flag if they want to. It feels overkill though.
