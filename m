From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] efont-unicode: init at 0.4.2
Date: Fri, 11 Jun 2021 19:27:07 +0000
Message-ID: <126593.c859793592@nixpkgs.nixlore.dev>
In-Reply-To: <126593@nixpkgs.nixlore.dev>
References: <126593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126593#issuecomment-859793592
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`buildPackages` is needed because the cross-compilation infrastructure can't deal with overrides. For example, if a package is built with `callPackage ./something { boost = boost_166; }`, it won't automagically cross-compile under the `pkgsCross` overlay. Instead `callPackage ./something { boost = buildPackages.boost_166; }` will.

Now, some fonts use an "override" `{ inherit (xorg) fonttosfnt mkfontdir; }`, this should break as well under `pkgsCross`, the solution again is to use `buildPackges.xorg`. Your package is working because it has no such override, still I don't understand how callPackage is picking up `mkfontscale` and `fonttosfnt`, since these do not seem to be in the top-level, or are they?
