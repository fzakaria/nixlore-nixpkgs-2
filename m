From: "Laurent2916" <Laurent2916@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.fugashi: init at 1.2.1
Date: Wed, 21 Jun 2023 19:08:45 +0000
Message-ID: <235798.rc1237518770@nixpkgs.nixlore.dev>
In-Reply-To: <235798.rc1235977309@nixpkgs.nixlore.dev>
References: <235798@nixpkgs.nixlore.dev> <235798.rc1235977309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235798#discussion_r1237518770
X-GitHub-Login: Laurent2916
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/unidic/default.nix b/pkgs/development/python-modules/unidic/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +    hash = "sha256-srhQDXGgoIMhYuCbyQB3kF4LrODnoOqLbjBQMvhPieY=";
> +  };
> +
> +  postPatch = ''
> +    substituteInPlace requirements.txt \
> +      --replace "wasabi>=0.6.0,<1.0.0" "wasabi"
> +    substituteInPlace setup.cfg \
> +      --replace "wasabi>=0.6.0,<1.0.0" "wasabi"

My bad, I did not check whether or not both were actually needed, it looks like only the substitution for setup.cfg is required.
