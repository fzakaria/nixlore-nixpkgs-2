From: "elitak" <elitak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Generated factorio mods
Date: Tue, 09 Jun 2020 16:09:44 +0000
Message-ID: <89799.c641405594@nixpkgs.nixlore.dev>
In-Reply-To: <89799@nixpkgs.nixlore.dev>
References: <89799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89799#issuecomment-641405594
X-GitHub-Login: elitak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is based off what I committed to my branch years ago? I was close to finishing, but the major features that I wanted to request from the upstream devs was sha256 hashes in their JSON, and ideally a way to fetch the mod zips without authentication, maybe with some token they issued for all Nix users. Otherwise, I was going to create my own open mirror of the nixified mod zips that refreshed daily.

I think my plan was to *not* store any json/nix in the nixpkgs tree, because it changed so often. Unlike executable dependencies (for example python packages, whose APIs remain largely the same between versions), the binary .zip factorio mods are highly volatile and have very strict dependencies.

I haven't investigated Nix Flakes very much, but I suspect that mechanism would be ideal, as it addresses this very issue of having to "freeze" the dependency graph to get reproducible builds.
