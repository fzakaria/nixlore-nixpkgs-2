From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pkgs.formats: Add libconfig format generator
Date: Tue, 15 Aug 2023 11:02:53 +0000
Message-ID: <246115.rc1294454775@nixpkgs.nixlore.dev>
In-Reply-To: <246115.rc1293680288@nixpkgs.nixlore.dev>
References: <246115@nixpkgs.nixlore.dev> <246115.rc1293680288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246115#discussion_r1294454775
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

I think using rust requires us to do so much parsing and validation already that we might just do it all the way. The idea was to use this test to check that our validator agrees with the library for every type (assuming I've remembered to add them all). Doing two runs of what *should* be the same validation logic on every config sounds wasteful.
