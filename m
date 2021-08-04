From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] dosage: 2018.04.08 -> 2.17
Date: Wed, 04 Aug 2021 20:03:16 +0000
Message-ID: <132535.rc682920511@nixpkgs.nixlore.dev>
In-Reply-To: <132535.rc682870655@nixpkgs.nixlore.dev>
References: <132535@nixpkgs.nixlore.dev> <132535.rc682870655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132535#discussion_r682920511
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/dosage/default.nix b/pkgs/applications/graphics/dosage/default.nix
> @@ -1,18 +1,16 @@
> [...]
> +  src = python3Packages.fetchPypi {
> +    inherit pname version;
> +    sha256 = "0vmxgn9wd3j80hp4gr5iq06jrl4gryz5zgfdd2ah30d12sfcfig0";
>    };
> -  checkInputs = with python3Packages; [ pytest responses ];
> -  propagatedBuildInputs = with python3Packages; [ colorama lxml requests pbr setuptools ];
> +
> +  checkInputs = with python3Packages; [ pytest pytest-xdist responses ];

Done, not sure whether just including it in the checkInputs is enough.

I've also been thinking this expression might fit better under pythonPackages but I'm not sure what the policy here is.
