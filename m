From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] stdenv: Nix-driven bootstrap of gcc
Date: Sun, 15 Jan 2023 04:39:55 +0000
Message-ID: <209870.c1383054517@nixpkgs.nixlore.dev>
In-Reply-To: <209870@nixpkgs.nixlore.dev>
References: <209870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209870#issuecomment-1383054517
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I need to find a way to run `nuke-references` on the `.o` and `.a` files that are used to compute the checksum, _before_ the checksum is computed.

Ugh, that's not enough.  All the absolute pathnames that get embedded into the binaries also need to have identical `pname`s.

And, of course, that `-frandom-seed` nonsense.
