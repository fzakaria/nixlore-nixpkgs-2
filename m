From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkPythonDerivation: validate propagatedBuildInputs and buildInputs use a matching python
Date: Thu, 22 Apr 2021 19:26:17 +0000
Message-ID: <120220.c825124810@nixpkgs.nixlore.dev>
In-Reply-To: <120220@nixpkgs.nixlore.dev>
References: <120220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120220#issuecomment-825124810
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Current error looks ilke:

Looks great to me!

> How about an ofborg check that really wants pname == attrname

That would also need to consider variants, which would then be forced to fix their `pname`, for example like
```
hdf5-mpi = appendToName "mpi" (hdf5.override { ...
```
That seems like a good idea.

A problematic case would be Python packages. Their `pname` is actually different; the function you're editing now prefixes `pythonX.Y` to its name. An option there is to make that `pname` for example `pythonXYPackages.flake`. But then how do we deal with a dot in a `pname`? This clearly could get complex.
