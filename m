From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/security/wrappers: use musl rather than glibc and explicitly unset insecure env vars
Date: Thu, 12 Oct 2023 19:10:26 +0000
Message-ID: <259039.c1760223814@nixpkgs.nixlore.dev>
In-Reply-To: <259039@nixpkgs.nixlore.dev>
References: <259039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259039#issuecomment-1760223814
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I just noticed on a friends laptop that he needed to download the final GCC for musl which is ~350 MB just to build the wrappers which is suboptimal and a bit wasteful.

When we had that discussion a few months back on whether it was fine to require a compiler to build custom wrapper binaries for each wrapper, the assumption was that this shouldn't happen in most cases because wrappers should get cached due to being built for NixOS tests (running on Hydra) already. I'm kind of surprised that this isn't the case. Which wrapper is causing this? It should get tests added.
