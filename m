From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/dconf: support generating from attrs
Date: Tue, 13 Jun 2023 02:11:55 +0000
Message-ID: <234615.rc1227437086@nixpkgs.nixlore.dev>
In-Reply-To: <234615.patch.038d78d4ce9f@nixpkgs.nixlore.dev>
References: <234615@nixpkgs.nixlore.dev> <234615.patch.038d78d4ce9f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234615#discussion_r1227437086
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/dconf.nix b/nixos/modules/programs/dconf.nix
> @@ -1,55 +1,174 @@
> [...]
> -    '';
> -  };
> +
> +  # Compile keyfiles to Dconf DB
> +  compileDconfDb = dir: pkgs.runCommand "dconf-db"
> +    {
> +      nativeBuildInputs = [ pkgs.dconf ];
> +    } "dconf compile $out ${dir}";

Looks like this does not compile ibus database for some reason:

https://github.com/NixOS/nixpkgs/blob/486d2ce7d68af106bb5eccc46bc9f1fd4c7294b4/nixos/modules/i18n/input-method/ibus.nix#L66
