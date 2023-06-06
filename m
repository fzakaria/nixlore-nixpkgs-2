From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python310Packages.argilla: init at 1.8.0
Date: Tue, 06 Jun 2023 11:15:49 +0000
Message-ID: <235951.rc1219443866@nixpkgs.nixlore.dev>
In-Reply-To: <235951.patch.dbce6a4505c7@nixpkgs.nixlore.dev>
References: <235951@nixpkgs.nixlore.dev> <235951.patch.dbce6a4505c7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235951#discussion_r1219443866
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/argilla/default.nix b/pkgs/development/python-modules/argilla/default.nix
> @@ -0,0 +1,70 @@
> [...]
> +    rev = "v${version}";
> +    hash = "sha256-pUfuwA/+fe1VVWyGxEkvSuJLNxw3sHmp8cQZecW8GWY=";
> +  };
> +
> +  postPatch = ''
> +    substituteInPlace pyproject.toml \
> +      --replace '"rich <= 13.0.1"' '"rich < 14.0.0"' \
> +      --replace '"numpy < 1.24.0"' '"numpy < 1.25.0"'

This will easily break, when we bump these dependencies the next time. Just remove the pins.
