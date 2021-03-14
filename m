From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/79] pythonPackages.*: switch many packages to disabledTestPaths
Date: Sun, 14 Mar 2021 16:25:19 +0000
Message-ID: <115365.rc593925570@nixpkgs.nixlore.dev>
In-Reply-To: <115365.patch.0f92d310415f@nixpkgs.nixlore.dev>
References: <115365@nixpkgs.nixlore.dev> <115365.patch.0f92d310415f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115365#discussion_r593925570
X-GitHub-Login: risicle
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

What's the story with these? Do you think they're now redundant?
