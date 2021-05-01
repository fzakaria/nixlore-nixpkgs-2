From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] add maintainer scripts for haskell package generation
Date: Sat, 01 May 2021 16:50:45 +0000
Message-ID: <121391.c830660764@nixpkgs.nixlore.dev>
In-Reply-To: <121391@nixpkgs.nixlore.dev>
References: <121391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121391#issuecomment-830660764
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would rather rework `callHackage` and have `all-cabal-hashes` be the unpacked version. Having a compressed store path has no real advantages in that case because we compress them anyways while fetching from a binary cache. However mounting a tar archive will probably have significant impact on either RAM usage or access performance over having the archive already unpacked in store.
