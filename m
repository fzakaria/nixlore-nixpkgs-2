From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.shtab: init at 1.4.2
Date: Fri, 03 Dec 2021 18:36:07 +0000
Message-ID: <145481.rc762161533@nixpkgs.nixlore.dev>
In-Reply-To: <145481.rc759608226@nixpkgs.nixlore.dev>
References: <145481@nixpkgs.nixlore.dev> <145481.rc759608226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145481#discussion_r762161533
X-GitHub-Login: SuperSandro2000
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

Thats strange. setuptools_scm is used a lot in pythonPackages and I never saw that it requires internet connectivity. What does it try to download? Do we need to add that afterwards?
