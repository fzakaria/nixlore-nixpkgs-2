From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `mkShell` alternative that doesn't include stdenv, for use with `direnv` or impure `nix develop`
Date: Tue, 23 Nov 2021 01:13:54 +0000
Message-ID: <147060.c976083509@nixpkgs.nixlore.dev>
In-Reply-To: <147060@nixpkgs.nixlore.dev>
References: <147060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/147060#issuecomment-976083509
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not certain which packages rely on them and which don't. I'm not pulling in compilers. I am doing things like `autoconf`, `jq`, etc. One project does use `pkg-config` and `openssl`, which really just needs a particular env var set, and I'm not sure if that's constructed with a setup hook or some other mechanism.

I suppose what I really care about here is just ensuring the `PATH` var in my shell contains only what I requested. In theory that means "save PATH before doing anything, run setup, then reset PATH and rebuild it using just the declared dependencies without stdenv". This approach also provides a convenient spot to say "don't do this last part if it's a pure shell".
