From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] clamav: 0.103.5 -> 0.105.0
Date: Mon, 16 May 2022 08:32:28 +0000
Message-ID: <172851.rc873461454@nixpkgs.nixlore.dev>
In-Reply-To: <172851.rc872459779@nixpkgs.nixlore.dev>
References: <172851@nixpkgs.nixlore.dev> <172851.rc872459779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172851#discussion_r873461454
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/clamav/default.nix b/pkgs/tools/security/clamav/default.nix
> @@ -1,52 +1,34 @@
> [...]
> -  '';
> +  cmakeFlags = [
> +    "-DSYSTEMD_UNIT_DIR=${placeholder "out"}/lib/systemd"
> +  ];
>  
>    # Only required for the unit tests
> -  hardeningDisable = [ "format" ];
> +  #hardeningDisable = [ "format" ];

Whoops, I tried just commenting it out to see if it's still necessary and then forgot to remove it completely after seeing that the tests now work without disabling that hardening.
