From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] JAX ecosystem: `jaxlib` should never be in `propagatedBuildInputs`
Date: Tue, 15 Feb 2022 22:03:36 +0000
Message-ID: <156808.c1040841451@nixpkgs.nixlore.dev>
In-Reply-To: <156808@nixpkgs.nixlore.dev>
References: <156808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156808#issuecomment-1040841451
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


> we need concrete ideas not just "don't do it".

What about using `packageOverrides` in your `shell.nix` wouldn't work?
If you want cached packages then you could put all packages built with jaxlibWithCuda on cachix.


> I believe exactly zero actually _need_ that dependency at build time => the case can be made for raising the corresponding issues with the upstream to remove this dependency.

`propagatedBuildInputs` is for run time dependencies, not build time
