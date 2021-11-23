From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uboot: only apply raspberry pi patches to raspberry pi builds
Date: Tue, 23 Nov 2021 20:28:31 +0000
Message-ID: <146634.c977143372@nixpkgs.nixlore.dev>
In-Reply-To: <146634@nixpkgs.nixlore.dev>
References: <146634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146634#issuecomment-977143372
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The main issue here is that `buildUBboot` is assumed to be an external interface, while in reality it is an internal interface being exposed. It may have been exposed such that `callPackage` was able to provide `buildUBboot` to the few U-Boots that were once defined in external files. It is from before I started maintaining U-Boot.

We (overall, not we people in this discussion) had the discussion about applying patches in the past, and the preferred option was to always apply patches all the time, to better dogfood them, rather than accidentally cause partial build failures.

I understand we need a solution to this issue, but I really believe this is not the way forward. Mainly because this is pushing aside the real issue that at some point in the future we may need to apply "for Nixpkgs" patches, and at that point the issue comes back.
