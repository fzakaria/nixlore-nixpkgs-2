From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pydrive2: init at 1.10.0
Date: Fri, 21 Jan 2022 17:59:32 +0000
Message-ID: <97415.rc789883553@nixpkgs.nixlore.dev>
In-Reply-To: <97415.patch.decb45313390@nixpkgs.nixlore.dev>
References: <97415@nixpkgs.nixlore.dev> <97415.patch.decb45313390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97415#discussion_r789883553
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pydrive2/default.nix b/pkgs/development/python-modules/pydrive2/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +  src = fetchPypi {
> +    pname = "PyDrive2";
> +    inherit version;
> +    sha256 = "1av3fkbq8xvrvshy8yiq6ysllwll1mfcaspv4aww1xhyzys1kggp";
> +  };
> +
> +  # the tests require GCP credentials
> +  doCheck = false;

Please add a pythonImportsCheck instead and move doCheck after all *buildInputs.
