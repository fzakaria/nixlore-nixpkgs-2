From: "mayl" <mayl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Build arbitrary Julia package environments in Nixpkgs
Date: Tue, 05 Sep 2023 22:47:24 +0000
Message-ID: <225513.c1707408977@nixpkgs.nixlore.dev>
In-Reply-To: <225513@nixpkgs.nixlore.dev>
References: <225513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225513#issuecomment-1707408977
X-GitHub-Login: mayl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @thomasjm -  I think I may have stumbled into another package which isn't working:

I try to build:
```
julia.withPackages ["TempestSDR"]
```
and on two different machines I get the following trace:
```
       >   File "/nix/store/5sscfa2xlzckf92rnsbkfpd935gx3a6h-python/sources_nix.py", line 57, in <module>
       >     sha256 = "{version_to_use["nix-sha256"]}";
       > KeyError: 'nix-sha256'
```Separately, do you think there is a path to incorporating [artifact overrides](https://pkgdocs.julialang.org/v1/artifacts/#Overriding-artifact-locations) into this work?  I think it would be really powerful and nice to be able to pass in `nix` built substitutes for certain libraries as needed.
