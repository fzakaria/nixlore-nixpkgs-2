From: "catern" <catern@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python-keystoneclient: Init at 4.1.0 (+ all openstack dependencies)
Date: Mon, 31 Aug 2020 13:13:45 +0000
Message-ID: <96624.rc480120830@nixpkgs.nixlore.dev>
In-Reply-To: <96624.rc479690262@nixpkgs.nixlore.dev>
References: <96624@nixpkgs.nixlore.dev> <96624.rc479690262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96624#discussion_r480120830
X-GitHub-Login: catern
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/debtcollector/default.nix b/pkgs/development/python-modules/debtcollector/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +  src = fetchPypi {
> +    pname = "debtcollector";
> +    inherit version;
> +    sha256 = "0ab8ic9bk644i8134z044kpcf6pvawqf4rq4xgv1p11msbs82ybq";
> +  };
> +  
> +  buildInputs = pyModuleDeps;
> +  propagatedBuildInputs = pyModuleDeps;

It would be better to not have the separate pyModuleDeps variable now that it is no longer needed.
