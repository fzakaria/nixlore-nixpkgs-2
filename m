From: "catern" <catern@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python-keystoneclient: Init at 4.1.0 (+ all openstack dependencies)
Date: Sat, 29 Aug 2020 21:07:39 +0000
Message-ID: <96624.rc479690262@nixpkgs.nixlore.dev>
In-Reply-To: <96624.patch.b33606c79e58@nixpkgs.nixlore.dev>
References: <96624@nixpkgs.nixlore.dev> <96624.patch.b33606c79e58@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96624#discussion_r479690262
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

Why are both of these set? Anything in propagatedBuildInputs is available at build time.
