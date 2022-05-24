From: "milahu" <milahu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jami: 20211223.2.37be4c3 -> 20220503.1550.0f35faa
Date: Tue, 24 May 2022 19:01:42 +0000
Message-ID: <174275.c1136326380@nixpkgs.nixlore.dev>
In-Reply-To: <174275@nixpkgs.nixlore.dev>
References: <174275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174275#issuecomment-1136326380
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @milahu Would you like to implement the fix you proposed in [#169296 (comment)](https://github.com/NixOS/nixpkgs/pull/169296#issuecomment-1133896656) to ease futures works?

im on it

> What if we need to load something from multiple paths, guess qt-env still has to be a thing.

yes. qtconfig returns strings, and these are used directly as file paths
we would need some kind of lazy-evaluating string proxy
which resolves the actual file path as late as possible.
probably this can be done in C++ but ... expensive to implement
