From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: remove allowSubstitutes = false from core modules
Date: Tue, 14 Mar 2023 14:13:01 +0000
Message-ID: <221041.c1468179915@nixpkgs.nixlore.dev>
In-Reply-To: <221041@nixpkgs.nixlore.dev>
References: <221041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221041#issuecomment-1468179915
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't understand what's annoying about not using substitutes for these? Surely, spending the milliseconds it takes to create a trivial file is preferable to reaching out over the network, especially considering how unreliable networking can be. _Especially_ considering debugging network connectivity problems is likely to involve tweaking systemd units directly or indirectly, so you wouldn't want these attempting to reach out to a substituter.

It means your CI is always having to fetch everything it needs to build these, instead of them being properly cached. It's extremely annoying because it balloons the build time of seemingly minor system changes by causing hundreds of paths to be fetched just to build a text file that was already built and cached previously.
