From: "xvapx" <xvapx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tribler needs update from 7.4.4 to 7.5.1
Date: Wed, 17 Mar 2021 18:31:21 +0000
Message-ID: <93053.c801315904@nixpkgs.nixlore.dev>
In-Reply-To: <93053@nixpkgs.nixlore.dev>
References: <93053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/93053#issuecomment-801315904
X-GitHub-Login: xvapx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, so multiple Tribler python dependencies are not avaliable on nixpkgs or need different versions of what we have.

As of now, I'll mark it as broken.

To get Tribler working with the current version, I would need at least to:
* Add these python libraries:
webargs5
aiohttp-apispec
webtest-aiohttp

* Update these ones:
chardet
semver
aiohttp

* Downgrade:
apispec

And maybe more, I still haven't got it working again.

cc @FRidh 

I don't mind PRing and testing, but i know the python ecosystem is delicate and currently new packages are not desired.
Also I don't suppose downgrading a library is really a good idea, but [i'ts a dependency of a dependency and there is no new compatible version for now](https://github.com/maximdanilchenko/aiohttp-apispec/issues/105).

Is there an accepted way of including these dependencies in Tribler instead of pythonPackages or any other way I can get this working without creating conflicts with the python infrastructure?
