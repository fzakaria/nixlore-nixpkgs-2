From: "michaeladler" <michaeladler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.shtab: init at 1.4.2
Date: Mon, 06 Dec 2021 07:55:39 +0000
Message-ID: <145481.rc762769700@nixpkgs.nixlore.dev>
In-Reply-To: <145481.rc759608226@nixpkgs.nixlore.dev>
References: <145481@nixpkgs.nixlore.dev> <145481.rc759608226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145481#discussion_r762769700
X-GitHub-Login: michaeladler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/shtab/default.nix b/pkgs/development/python-modules/shtab/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +    sha256 = "sha256-oR8pa/FJ3ywcx4GUHkhRkSmK0bdF3BHQHLImxVWv98s=";
> +  };
> +
> +  postPatch = ''
> +    substituteInPlace setup.py \
> +      --replace "use_scm_version=True" "version='${version}'"
> +    sed -i -e 's/setuptools>=[0-9\.]*;//' setup.cfg
> +    sed -i -e 's/setuptools_scm\[toml\]>=[0-9\.]*//' setup.cfg

Reading the output carefully I realized that setuptools_scm itself was missing! Adding it to the buildInputs fixed the problem. Thanks! I have updated the PR.
