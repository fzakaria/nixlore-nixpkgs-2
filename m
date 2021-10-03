From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.whirlpool-sixth-sense: init at 0.15.1
Date: Sun, 03 Oct 2021 16:54:18 +0000
Message-ID: <140279.rc720856000@nixpkgs.nixlore.dev>
In-Reply-To: <140279.patch.2803b68946db@nixpkgs.nixlore.dev>
References: <140279@nixpkgs.nixlore.dev> <140279.patch.2803b68946db@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140279#discussion_r720856000
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/whirlpool-sixth-sense/default.nix b/pkgs/development/python-modules/whirlpool-sixth-sense/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +    # Remove parsing of requirements.txt which doesn't exist
> +    sed -i -e '6,7d' setup.py
> +    substituteInPlace setup.py \
> +      --replace "install_requires," "[],"
> +  '';
> +
> +  # Tests are not shipped at the moment, https://github.com/abmantis/whirlpool-sixth-sense/issues/2
> +  doCheck = false;

Can we fetch form github instead?
