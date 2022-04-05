From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `ghcjs.ghcWithPackages` fails with "error: value is a path while a set was expected" for certain packages
Date: Tue, 05 Apr 2022 10:53:14 +0000
Message-ID: <158600.c1088556875@nixpkgs.nixlore.dev>
In-Reply-To: <158600@nixpkgs.nixlore.dev>
References: <158600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/158600#issuecomment-1088556875
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to be fixed by a964dcad739fe70ed5e01646594aafdfb2be4560, for the evaluation part, as now a `withPackages` environment with all packages mentioned in [your comment](https://github.com/NixOS/nixpkgs/issues/158600#issuecomment-1032536705) can be instantiated.

The remaining problem is that, well, `ghcjs` can't be built at the moment (#166553).
