From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Update JAX and fix aarch64-darwin build
Date: Tue, 14 Mar 2023 22:16:04 +0000
Message-ID: <219778.c1468913769@nixpkgs.nixlore.dev>
In-Reply-To: <219778@nixpkgs.nixlore.dev>
References: <219778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219778#issuecomment-1468913769
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Yeah but I want to build it on a different system too so I can diff them. Usually if different systems need different shas it means the deps have system specific files in them, which we can delete and rebuild during the build. Ideally the output of the fetch only has system independent files that were downloaded.

Ohhhh this is in regards to `fetchAttrs`? Yeah I don't really know anything about that. It'd be really great if we could get all platforms on the same `fetchAttrs` hash!

> I'm proposing keeping only one of the two, so we don't duplicate the maintenance effort. Ideally it would be the source one, that's why I'm trying to figure out what is causing the diff in the deps shas, so we can develop the derivation for all systems more easily.

There are still benefits to having the binary build around. It's a lot easier to hack on, and users (like myself) occasionally need to override things in order to upgrade/downgrade versions, play around with settings, etc. Luckily the maintenance burden of the binary build is much lower.
