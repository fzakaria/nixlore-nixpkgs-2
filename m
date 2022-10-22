From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pkgsx86Darwin: init
Date: Sat, 22 Oct 2022 13:03:39 +0000
Message-ID: <161657.c1287785353@nixpkgs.nixlore.dev>
In-Reply-To: <161657@nixpkgs.nixlore.dev>
References: <161657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161657#issuecomment-1287785353
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don’t have much to add except I agree regarding the name. Considering that macOS 10.12 (the version supported by the default x86_64-darwin SDK) supports 32-bit processes, I can see there being some confusion with the name even though nixpkgs doesn’t (and shouldn’t) support 32-bit Darwin.

One thing I wonder is how usable `pkgsCross.x86_64-darwin` should be from aarch64-darwin. I get an infinite recursion when trying to do `nix build nixpkgs#pkgsCross.x86_64-darwin.hello`, but if that were fixed, would it be preferable to `pkgsx86_64Darwin.hello` in most cases (due to using aarch64-darwin `nativeBuildInputs` where possible)?
