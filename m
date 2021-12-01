From: "michaeladler" <michaeladler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.shtab: init at 1.4.2
Date: Wed, 01 Dec 2021 07:17:58 +0000
Message-ID: <145481.rc759911799@nixpkgs.nixlore.dev>
In-Reply-To: <145481.rc759608226@nixpkgs.nixlore.dev>
References: <145481@nixpkgs.nixlore.dev> <145481.rc759608226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145481#discussion_r759911799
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

It's not about the versions, it's about removing setuptools_scm as this requires having network connectivity during the build which fails in the sandbox.
But I don't need to remove setuptools, so I will keep that one in. I only need to remove the setuptools_scm string [here](https://github.com/iterative/shtab/blob/eb60f65335bc66ba36f5cf654f5f4fb4b9b8f2f8/setup.cfg#L69).
