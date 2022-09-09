From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `pkgsStatic.cachix` fails to build
Date: Fri, 09 Sep 2022 17:45:23 +0000
Message-ID: <188401.c1242282504@nixpkgs.nixlore.dev>
In-Reply-To: <188401@nixpkgs.nixlore.dev>
References: <188401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/188401#issuecomment-1242282504
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The issue is that Cabal ignores the `PKG_CONFIG` environment variable and tries to call the unprefixed `pkg-config` binary which doesn't exist when cross compiling. This is something we'll need to pitch to upstream and patch in ourselves.

Edit: Nevermind what I said, we do tell Cabal about pkg-config via `--with-pkg-config`.
