From: "Ralith" <Ralith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Apps launched by xdg-open can misbehave when called from FHS envs or wrapped programs
Date: Fri, 09 Jan 2026 19:39:19 +0000
Message-ID: <160923.c3730322362@nixpkgs.nixlore.dev>
In-Reply-To: <160923@nixpkgs.nixlore.dev>
References: <160923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/160923#issuecomment-3730322362
X-GitHub-Login: Ralith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> That's a terrible idea, a user's PATH is full of all sorts of binaries that should not be part of a systemd service without explicit opt-in.

It bears emphasis that exporting PATH does not make anything "part of a systemd service". It *allows* services to start *other*, non-service, binaries from PATH, which is (as @sliedes has explained) exactly the intended use case of some services. Presence or absence of PATH is not, in any case, anything remotely resembling a security boundary.

We also discussed the possibility of modifying *only* the xdg-desktop-portal unit to expose PATH. This is a worse solution for a few reasons:
- It's much harder to determine what PATH the user expects from scratch in a clean environment than it is to propagate the path that the session was started in.
- Prior art/upstream documentation cited above establish that propagating PATH to the user unit environment is conventional.
- Due to that convention, other services than xdg-desktop-portal may reasonably have similar expectations -- and be similarly difficult for most users to debug when that expectation is undermined.
