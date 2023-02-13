From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] init: Chromium headless-shell at stable (110.0.5481.77)
Date: Mon, 13 Feb 2023 22:08:48 +0000
Message-ID: <216085.r1296518943@nixpkgs.nixlore.dev>
In-Reply-To: <216085@nixpkgs.nixlore.dev>
References: <216085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216085#pullrequestreview-1296518943
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Hm, thanks for the effort but tbh I'm not sure if we actually need/want this in Nixpkgs. I definitely understand the motivation behind it but it also comes with drawbacks. We have to maintain yet another Chromium package (especially the gn build parameters change from time to time - that's why we're using this approach for ungoogled-chromium: 1122130c6f5b1bd388334ba02f06383ab4ceffa6). I'm not keen on maintaining another Chromium package so `chromiumHeadlessShell` would need a dedicated maintainer (probably you). The maintainer would have to test major version bumps in advance (so that we don't delay security updates) and fix potential issues. Building Chromium also takes a lot of CPU time. Hydra can handle it but we also don't build `chromiumBeta` and `chromiumDev` for a reason. I'm not sure if there's enough demand for this package to justify adding it to Nixpkgs (there are more variants that we could package and Nix isn't "efficient" in terms of storage space anyway). Would be great to get some community feedback on this. I won't block merging this but you'll (likely) have to find/convince someone else to do it.

PS: CI is broken and the commit messages aren't ready yet.
