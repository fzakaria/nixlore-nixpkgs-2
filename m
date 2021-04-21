From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3.pkgs.telfhash: init at unstable-2021-01-29
Date: Wed, 21 Apr 2021 00:50:23 +0000
Message-ID: <119991.rc617127791@nixpkgs.nixlore.dev>
In-Reply-To: <119991.patch.46a3c90f0203@nixpkgs.nixlore.dev>
References: <119991@nixpkgs.nixlore.dev> <119991.patch.46a3c90f0203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119991#discussion_r617127791
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/telfhash/default.nix b/pkgs/development/python-modules/telfhash/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +    repo = "telfhash";
> +    rev = "b5e398e59dc25a56a28861751c1fccc74ef71617";
> +    sha256 = "jNu6qm8Q/UyJVaCqwFOPX02xAR5DwvCK3PaH6Fvmakk=";
> +  };
> +
> +  # The tlsh library's name is just "tlsh"
> +  preBuild = ''
> +    sed 's@python-tlsh@tlsh@' -i requirements.txt

Please use substituteInPlace.
