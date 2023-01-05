From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos: Fix cross compilation of derivations defined in NixOS via pkgs
Date: Thu, 05 Jan 2023 13:56:56 +0000
Message-ID: <190358.c1372246172@nixpkgs.nixlore.dev>
In-Reply-To: <190358@nixpkgs.nixlore.dev>
References: <190358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190358#issuecomment-1372246172
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'd like to understand this. @ck3d can you explain why `__splicedPackages` is needed?

So that the packages will have a __spliced attrset which contains buildHost hostTarget etc which are then selected by mkDerivation

With callPackage the packages are gotten from the spliced set
