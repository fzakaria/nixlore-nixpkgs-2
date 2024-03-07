From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Revive FreeBSD stdenv
Date: Thu, 07 Mar 2024 15:10:57 +0000
Message-ID: <254801.c1983720090@nixpkgs.nixlore.dev>
In-Reply-To: <254801@nixpkgs.nixlore.dev>
References: <254801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254801#issuecomment-1983720090
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I was able to remove the freebsd version number from the platform tuple. This means that we will have to default to the lowest supported version of the freebsd userland, which I am declaring right now to be 14. I may fix 13 at some point and add it

The version number is intentionally part of the platform tuple and should stay that way. It is probably necessary to adjust Nix' `configure.ac` to make the population of `system` a bit smoother on FreeBSD, but that should be pretty easy. This system is much more robust, since the selection of the version via the nixpkgs config does not indicate incompatibilty. GNU config supports the versioned tuples fine.
