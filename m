From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.shtab: init at 1.4.2
Date: Tue, 30 Nov 2021 19:47:01 +0000
Message-ID: <145481.rc759607445@nixpkgs.nixlore.dev>
In-Reply-To: <145481.patch.f1ade1ed8e47@nixpkgs.nixlore.dev>
References: <145481@nixpkgs.nixlore.dev> <145481.patch.f1ade1ed8e47@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145481#discussion_r759607445
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/shtab/default.nix b/pkgs/development/python-modules/shtab/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +  postPatch = ''
> +    substituteInPlace setup.py \
> +      --replace "use_scm_version=True" "version='${version}'"
> +    sed -i -e 's/setuptools>=[0-9\.]*;//' setup.cfg
> +    sed -i -e 's/setuptools_scm\[toml\]>=[0-9\.]*//' setup.cfg
> +  '';
> +
> +  doCheck = false;

Please add a pythonImportsCheck.
