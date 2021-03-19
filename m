From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/79] pythonPackages.*: switch many packages to disabledTestPaths
Date: Fri, 19 Mar 2021 17:06:02 +0000
Message-ID: <115365.rc597841869@nixpkgs.nixlore.dev>
In-Reply-To: <115365.rc593925570@nixpkgs.nixlore.dev>
References: <115365@nixpkgs.nixlore.dev> <115365.rc593925570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115365#discussion_r597841869
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/kubernetes/default.nix b/pkgs/development/python-modules/kubernetes/default.nix
> @@ -1,34 +1,32 @@
> [...]
> +  #   sed -e 's/sphinx>=1.2.1,!=1.3b1,<1.4 # BSD/sphinx/' -i test-requirements.txt
> +
> +  #   # This is used to randomize tests, which is not reproducible. Drop it.
> +  #   sed -e '/randomize/d' -i test-requirements.txt
> +  # ''
> +  # # This is a python2 and python3.2 only requiremet since it is a backport of a python-3.3 api.
> +  # + lib.optionalString (pythonAtLeast "3.3")
> +  # "sed -e '/ipaddress/d' -i requirements.txt";

most likely if the package isn't used in python 2 anymore.
