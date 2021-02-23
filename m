From: "Thra11" <Thra11@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Osmscout server
Date: Tue, 23 Feb 2021 09:57:32 +0000
Message-ID: <108354.c784049478@nixpkgs.nixlore.dev>
In-Reply-To: <108354@nixpkgs.nixlore.dev>
References: <108354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108354#issuecomment-784049478
X-GitHub-Login: Thra11
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, I tend to go with a policy along the lines of, "If an optional backend is on by default, supported on this platform, and not too much extra effort to include, then include it, as some users may want it".

> Alteranative is to package it as you did and be ready to disable the backend in OSM Scout Server as soon as libosmscout will be updated to newer versions.

I think this is probably a reasonable approach. At the moment, there are no other packages which depend libosmscout, so it is unlikely to be updated to an incompatible version in the near future. NixOS _does_ support having multiple versions of a package, so long as the added complexity justifies it. osmscout-server's `disable_osmscout` flag will be handy if we do want to disable it.
