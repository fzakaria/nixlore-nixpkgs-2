From: "nrdxp" <nrdxp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt6: 6.3.0 -> 6.3.1
Date: Tue, 05 Jul 2022 00:28:40 +0000
Message-ID: <178171.c1174474601@nixpkgs.nixlore.dev>
In-Reply-To: <178171@nixpkgs.nixlore.dev>
References: <178171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178171#issuecomment-1174474601
X-GitHub-Login: nrdxp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Would the ninja fix solve the problems we are having building qtwebengine on hydra?

> This appears to fix the broken qtwebengine build so I think we should merge it.

The existing package itself is not broken. It's a ulimit issue with Nix itself. See here:
https://discourse.nixos.org/t/why-is-qt6-qtwebengine-failing-ulimit-n/19539

Further, these build patches seem to cause the builder to stall out completely at random places during the build. Each time I try to build it, it stalls in a different place, so I cannot complete the build because it just stalls permanently. Considering that, I am not in favor of the build patches, as without them the build completes just fine, although it does seem to progress more slowly. I would take a reliable build over a fast one any day.
