From: "ckiee" <ckiee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pkgs.formats: Add libconfig format generator
Date: Mon, 14 Aug 2023 16:07:40 +0000
Message-ID: <246115.rc1293680288@nixpkgs.nixlore.dev>
In-Reply-To: <246115.patch.3530342dccf3@nixpkgs.nixlore.dev>
References: <246115@nixpkgs.nixlore.dev> <246115.patch.3530342dccf3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246115#discussion_r1293680288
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

`validator.c` used to be ran on every generation to check it against the C `libconfig` source of truth in #208747 — now it seems it's been confined to a test. Why?
