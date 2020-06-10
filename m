From: "fps" <fps@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xonotic: fix a couple of bugs
Date: Wed, 10 Jun 2020 07:02:10 +0000
Message-ID: <90019.c641774567@nixpkgs.nixlore.dev>
In-Reply-To: <90019@nixpkgs.nixlore.dev>
References: <90019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90019#issuecomment-641774567
X-GitHub-Login: fps
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I used the default.nix from master. The biggest issues:

- Player UID tracking (for keeping player stats and records in defrag) not working
- Xolonium font missing

It's obvious from the package in master that especially player UIDs are not working because source/d0_blind_id is not built and linked, nor is the public key copied over to the installation path.

Also the xolonium font can't work since the freetype shared library path is not patchElf'ed in.
