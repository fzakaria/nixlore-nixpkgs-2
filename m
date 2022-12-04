From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python310Packages.spsdk: fix build by relaxing versions
Date: Sun, 04 Dec 2022 00:22:29 +0000
Message-ID: <203343.c1336285938@nixpkgs.nixlore.dev>
In-Reply-To: <203343@nixpkgs.nixlore.dev>
References: <203343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203343#issuecomment-1336285938
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tracked this down to because `pyocd` is packaged using `python3.callPackage`. Somehow, this corrupts the PYTHONPATH when building packages that depend upon it (like spsdk) using other versions of Python.

@sbruder would it be ok if I moved `pyocd` underneath `python-modules`?
