From: "sweber83" <sweber83@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zigbee2mqtt: 1.16.2 -> 1.22.1
Date: Sun, 05 Dec 2021 10:53:14 +0000
Message-ID: <147985.c986207567@nixpkgs.nixlore.dev>
In-Reply-To: <147985@nixpkgs.nixlore.dev>
References: <147985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147985#issuecomment-986207567
X-GitHub-Login: sweber83
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ck3d 
When I originally implemented the zigbee2mqtt package, I too thought about using yarn and yarn2nix instead of npm and node2nix.
I ended up using npm because yarn is not able to replicate the dependencies from `npm-shrinkwrap.json`.

The way you implemented it with yarn, every time the update script is run, one can end up with different dependencies in `yarn.lock`.
If you run the update script now, then wait a few days and run it again, the resulting `yarn.lock` can look different, because a new version of a dependency was released.
This way, we can't really use the update script for automated updates, because it will result in a new derivation although no new version of zigbee2mqtt was released.

I just noticed, the update script fetches `package.json` from master, so even without the yarn / shrinkwrap problem, it will create a new derivation as soon as there are new commits on master.
The way it should work is that it only produces a new derivation, when there's a new release version.
