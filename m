From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.ge25519: init at 0.2.0
Date: Wed, 03 Mar 2021 14:08:02 +0000
Message-ID: <114980.rc586445320@nixpkgs.nixlore.dev>
In-Reply-To: <114980.patch.10b1c7e54b97@nixpkgs.nixlore.dev>
References: <114980@nixpkgs.nixlore.dev> <114980.patch.10b1c7e54b97@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114980#discussion_r586445320
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/parts/default.nix b/pkgs/development/python-modules/parts/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "1ym238hxwsw15ivvf6gzmkmla08b9hwhdyc3v6rs55wga9j3a4db";
> +  };
> +
> +  # There are no tests at the moment only the requirement in tests_require
> +  postPatch = ''
> +    sed -i "/tests_require=["nose"],/d" setup.py

Please use substituteInPlace.
