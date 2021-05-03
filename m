From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] firebird: 2.5.7 -> 2.5.9, init 3.0.7, init 4.0.0-rc1
Date: Mon, 03 May 2021 18:14:22 +0000
Message-ID: <121546.rc625270990@nixpkgs.nixlore.dev>
In-Reply-To: <121546.rc625152524@nixpkgs.nixlore.dev>
References: <121546@nixpkgs.nixlore.dev> <121546.rc625152524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121546#discussion_r625270990
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/firebird/default.nix b/pkgs/servers/firebird/default.nix
> @@ -1,91 +1,98 @@
> [...]
> +    configureFlags = base.configureFlags ++ [ "--with-serivec-port=${builtins.toString port}" ] ++ (lib.optional  (icu != null) "--with-system-icu");
> +
> +    installPhase = "cp -r gen/firebird $out";
> +  });
> +
> +  firebird_3 = stdenv.mkDerivation (base // rec {
> +    version = "3.0.7";
> +    rev = "R${builtins.replaceStrings ["."] ["_"] version}";

Done
