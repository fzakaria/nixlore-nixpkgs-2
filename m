From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Package.mocket: 3.9.39 -> 3.9.40
Date: Wed, 17 Feb 2021 16:22:33 +0000
Message-ID: <113406.rc577752137@nixpkgs.nixlore.dev>
In-Reply-To: <113406.patch.27714804779c@nixpkgs.nixlore.dev>
References: <113406@nixpkgs.nixlore.dev> <113406.patch.27714804779c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113406#discussion_r577752137
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pook/default.nix b/pkgs/development/python-modules/pook/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +    owner = "h2non";
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "1s2c0g4jis1i6sc2db1v6cr9faib6bcpjlvwnc866z45vsf70lvy";
> +  };
> +
> +  # Separate development and examples from testing requirements
> +  patches = [ ./requirements.patch ];

Is this really required? Usually you only give it the checkInputs that are required for the calls we want to make. No need to patch requirements like this IMO.
