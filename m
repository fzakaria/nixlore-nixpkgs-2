From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] todosrht: 0.61.11 -> 0.62.1
Date: Mon, 12 Oct 2020 08:18:29 +0000
Message-ID: <100248.c706961024@nixpkgs.nixlore.dev>
In-Reply-To: <100248@nixpkgs.nixlore.dev>
References: <100248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100248#issuecomment-706961024
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> +1 at what @eadwu says regarding `buildGoModule` and required manual intervention to capture the hashes.

Here's an ugly way to get vendorSha256 in a script:

https://github.com/NixOS/nixpkgs/blob/62e614262ad4b9df3d40693350f516794e95ecda/pkgs/servers/gotify/update.sh#L32-L38

Though I know it's possible to use `nix-prefetch --expr` somehow..

> Ah, another reason was because `buildGoModule` was a fixed output derivation, which I didn't include into the update script by default, which would cause problems if not changed sometimes.

`buildGoModule` will stay a fixed output derivation for a long time to my estimate, it shouldn't block your convenience.
