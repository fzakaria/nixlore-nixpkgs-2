From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kb: init at 0.1.7
Date: Mon, 27 Feb 2023 01:14:20 +0000
Message-ID: <218509.rc1118193550@nixpkgs.nixlore.dev>
In-Reply-To: <218509.patch.d2b3adf3bc07@nixpkgs.nixlore.dev>
References: <218509@nixpkgs.nixlore.dev> <218509.patch.d2b3adf3bc07@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218509#discussion_r1118193550
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/kb/default.nix b/pkgs/tools/misc/kb/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +    sha256 = "0hjvf1ycwf4f8rnrshj30ij56mkji2ic3ibpschyvng5jslh1h9b";
> +  };
> +
> +  preBuild = ''
> +    substituteInPlace setup.py \
> +      --replace \
> +        "install_requires=[\"colored\",\"toml\",\"attr\",\"attrs\",\"gitpython\"]," \
> +        "install_requires=[\"colored\",\"toml\",\"attrs\",\"gitpython\"],"

Please add a clarifying comment, why you are removing `attr`.
