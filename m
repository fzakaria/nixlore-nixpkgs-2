From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pyopenssl fails to build on aarch64-darwin
Date: Sat, 25 Jun 2022 20:49:07 +0000
Message-ID: <175875.c1166359240@nixpkgs.nixlore.dev>
In-Reply-To: <175875@nixpkgs.nixlore.dev>
References: <175875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/175875#issuecomment-1166359240
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> YMMV, but I've built this package even though it's marked as broken, and everything that I use that at least depends on it works fine.

Building a python package that contains no Cython code is usually only checking the dependency constraints and then installing the files. To verify that a package actually works we need to execute tests. For pyopenssl until here most things kinda work on m1 macs **but** there are numerous failures in downstream packages which use the ffi interface. If a package 4 dependencies down the chain breaks because of this bug and pyopenssl has no upstream support for m1 macs since 2.5 years, the right thing to do is to mark it broken on that platform. Otherwise we gamble with every package that depends somehow on pyopenssl if it works or not and potentially waste lots of time debugging this exact issue over and over in other packages.
