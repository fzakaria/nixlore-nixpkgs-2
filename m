From: "eliasp" <eliasp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Qt/KDE applications segfault on start due to stale qmlcache
Date: Thu, 07 Jul 2022 22:52:46 +0000
Message-ID: <177720.c1178338554@nixpkgs.nixlore.dev>
In-Reply-To: <177720@nixpkgs.nixlore.dev>
References: <177720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/177720#issuecomment-1178338554
X-GitHub-Login: eliasp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This looks interesting! With this patch, could we load old cache files? They will have a different header format.

@ttuegel no - existing cache objects won't be used (as intended), esp. due to the now different header


After digging a bit deeper into this, my current outcome looks like this:

- pre-compiling as used by @symphorien might help a bit, but it seems it's not a magical silver bullet as some code-paths still only evaluate at runtime, so there'll be still a lot of caching going on.
- pre-compiling (at least until Qt 6.3/6.4) seems to come with a performance hit compared to using runtime-cached bytecode

Sources:
- https://www.qt.io/blog/the-new-qtquick-compiler-technology
- https://www.qt.io/blog/the-new-qt-quick-compiler-is-coming-in-qt

So I believe we still need proper (non-mtime based) handling of cache objects to fully fix this issue, no matter whether we should decide to globally or per package make use of qtquickcompiler.

I'll try to continue with my initial QCrytpographicHash-based approach during the next days to see whether this has the desired effect. My ultimate goal would be to upstream this at some point, as IMHO using the mtime of the binary's compile time is a fundamentally broken approach which:
- doesn't work for deterministic/reproducible builds
- is not immune to collisions, e.g. in massive build-farms when rebuilding many different packages at the same time and therefore potentially two different versions of the same package as well
