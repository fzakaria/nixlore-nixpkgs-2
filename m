From: "charles-dyfis-net" <charles-dyfis-net@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] {caddy2,h2o}: use hash of path as ETag in Nix store (take 2)
Date: Mon, 22 May 2023 22:40:53 +0000
Message-ID: <222354.c1558131623@nixpkgs.nixlore.dev>
In-Reply-To: <222354@nixpkgs.nixlore.dev>
References: <222354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222354#issuecomment-1558131623
X-GitHub-Login: charles-dyfis-net
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nix has an entire Linux distro (plus a large distribution of cross-platform application packages, and a huge public binary cache of content built from same) built off it -- a change that modifies the hash of every package that exists is not going to fly for the needs of a single language's standard library, much less a single upstream package.

Writing some code to look through `caddy adapt` output for configurations that look like they might be serving `/nix/store` contents without any directives modifying the `Last-Modified` header does strike me as it ought to be a reasonably straightforward addition to the NixOS module for caddy.
