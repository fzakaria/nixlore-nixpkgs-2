From: "mholt" <mholt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] {caddy2,h2o}: use hash of path as ETag in Nix store (take 2)
Date: Mon, 22 May 2023 23:47:54 +0000
Message-ID: <222354.c1558200344@nixpkgs.nixlore.dev>
In-Reply-To: <222354@nixpkgs.nixlore.dev>
References: <222354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222354#issuecomment-1558200344
X-GitHub-Login: mholt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Nix has an entire Linux distro (plus a large distribution of cross-platform application packages, and a huge public binary cache of content built from same) built off it -- a change that modifies the hash of every package that exists is not going to fly for the needs of a single language's standard library, much less a single upstream package.

Fair enough -- I just think both projects could equally say "yours has the bug" :upside_down_face: (Nix should use 0, Go should special-case 1.)

> Writing some code to look through caddy adapt output for configurations that look like they might be serving /nix/store contents without any directives modifying the Last-Modified header does strike me as it ought to be a reasonably straightforward addition to the NixOS module for caddy.

I wonder if it could be even simpler? Wait, are you talking about a module/plugin for NixOS or for Caddy? If a Caddy plugin, you could do this pretty easily I think: at write-time, see if the Last-Modified header has the value of 1 (whatever the ends up rendering as), and if so, delete it, then proceed to write. Probably just a few lines of code plus boilerplate.

If a NixOS module (i.e. if you have to do it from the outside), then let me know what your constraints are in terms of interacting with Caddy or a config and I'll see if I can help.
