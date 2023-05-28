From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.systems.doubles: add missing MIPS linux doubles
Date: Sun, 28 May 2023 23:03:00 +0000
Message-ID: <232885.r1448464834@nixpkgs.nixlore.dev>
In-Reply-To: <232885@nixpkgs.nixlore.dev>
References: <232885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232885#pullrequestreview-1448464834
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LGTM if you drop the `glibc.meta.broken=true` or wait for me to diagnose it.

Might want to specify which doubles were missing: big-endian and `isa{32,64}r6`.

IMHO it was a mistake for me to add the `isa{32,64}r6` triples in the first place.  I was just imitating what Debian does.  But those triples differ from the "vanilla" triples only in the addition of a `-march=` flag.  If you'd prefer to delete all of the `isa{32,64}r6` stuff from `lib/systems/` instead I think that would probably be a better way to go.  Obviously the big-endian additions to `lib/systems/doubles.nix` in this PR are a good thing and should be kept.
