From: "bobrik" <bobrik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ocamlPackages.ocaml: build fails on aarch64-apple-darwin
Date: Fri, 05 Nov 2021 21:20:14 +0000
Message-ID: <144785.c962227864@nixpkgs.nixlore.dev>
In-Reply-To: <144785@nixpkgs.nixlore.dev>
References: <144785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/144785#issuecomment-962227864
X-GitHub-Login: bobrik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Last successful build: https://hydra.nixos.org/build/151577668
First broken build: https://hydra.nixos.org/build/153146299

The latter provides the range of changes: c12858..f16e0e. Bisecting with `--first-parent` points at:

* https://github.com/NixOS/nixpkgs/issues/135477

Which is great. we can find the first broken build there: https://hydra.nixos.org/build/157648264

This needs a bit more bisecting to figure out, but it definitely used to work.
