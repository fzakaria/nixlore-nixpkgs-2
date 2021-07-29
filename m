From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] knightos-scas: fix cross compilation and enable documentation
Date: Thu, 29 Jul 2021 11:50:28 +0000
Message-ID: <131826.c889051859@nixpkgs.nixlore.dev>
In-Reply-To: <131826@nixpkgs.nixlore.dev>
References: <131826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131826#issuecomment-889051859
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We cannot do that when building it this way. We could move it to a different output though, like 'dev'. Since cmake doesn't know the concept of building for the 'build' system, we're now using the built tool from the 'native' built version for cross-compilation.

With make you could indeed build it during the cross-compilation, not depending on the 'native' version first. But in that case some more fixes are probably needed to the makefile.

With cmake I don't think there are any great solutions, it just doesn't have a concept for this otherwise. Meson and make do support it though.

Maybe it's best to figure out what the other issues are with the makefile and use that anyway? Then it's more upstreamable.
