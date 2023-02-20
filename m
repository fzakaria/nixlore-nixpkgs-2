From: "sheepforce" <sheepforce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: openmm
Date: Mon, 20 Feb 2023 14:16:03 +0000
Message-ID: <216577.c1437091875@nixpkgs.nixlore.dev>
In-Reply-To: <216577@nixpkgs.nixlore.dev>
References: <216577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/216577#issuecomment-1437091875
X-GitHub-Login: sheepforce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, it is specifically cb572732360 that breaks it. Not too surprising, its the update from GCC 11 -> GCC 12. The best fix for the moment seems to be to use the GCC 11 until OpenCL and vectorisation problems are resolved. Very much to my surprise
```nix
openmm = callPackage ../development/libraries/science/chemistry/openmm {
    stdenv = gcc11Stdenv;
  };
```
(and all lower gccXStdenv versions) still give me the GCC 12. @markuskowa do you know why this does not work?
