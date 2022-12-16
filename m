From: "alerque" <alerque@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sile 0.14.7
Date: Fri, 16 Dec 2022 09:04:27 +0000
Message-ID: <206284.c1354418110@nixpkgs.nixlore.dev>
In-Reply-To: <206284@nixpkgs.nixlore.dev>
References: <206284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206284#issuecomment-1354418110
X-GitHub-Login: alerque
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `bsdtar` dependency is not new, it's been needed for some time. We were just silently failing to build the manual properly if it didn't exist.

Checking for it at build time should only happen if `--enable-developer` (not applicable to the Nix build) or `--with-manual` are selected. The Nix build is currently setup to build the manual and put it in a docs package I guess. In order to build the manual the build system downloads a bunch of fonts, and `bsdtar` is used for extracting them. Previously failure to extract some fonts was not failing the build even though the resulting manual would be messed up.
