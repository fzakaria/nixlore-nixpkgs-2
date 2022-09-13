From: "eliasp" <eliasp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Qt/KDE applications segfault on start due to stale qmlcache
Date: Tue, 13 Sep 2022 07:54:12 +0000
Message-ID: <177720.c1245036129@nixpkgs.nixlore.dev>
In-Reply-To: <177720@nixpkgs.nixlore.dev>
References: <177720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/177720#issuecomment-1245036129
X-GitHub-Login: eliasp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Qt maintainer Thiago Macieira has told me on IRC essentially that, on the contrary, it is Nix which is fundamentally broken for having a fixed mtime, and this proposed patch would not be accepted upstream due to the speed penalty of having to read in and hash every .qml file every startup. I don't know if his opinions are similar to the rest of the Qt project's, but it is a valid data point.

It's disappointing to hear this, but I believe it's not a NixOS-specific issue, as based on current adoption uptake, sooner or later every distribution/ISV/build-process will utilize reproducible build paradigms, [heavily relying on deterministic timestamps](https://reproducible-builds.org/docs/timestamps/). We might have to build a comprehensive set of arguments to convince the Qt community of this approach and why it is the right one. 

If this happens on startup, the performance impact would be IMHO negligible, as the file has to be read into memory anyways and hashing is quite inexpensive (in terms of CPU consumption) nowadays, esp. since some CPUs now even have hashing instructions, e.g. [Intel® SHA Extensions](https://www.intel.com/content/www/us/en/developer/articles/technical/intel-sha-extensions.html).

> I will try to test your patch next week or so and see if it solves my problems with qmlcaches and Qt Creator projects.

I didn't get around yet to actually test it, this was blindly hacked together and I didn't even try to compile it yet - you might be lucky and it "simply works", but expect some fiddling with it before it builds.

> I think using the content hash is the obviously correct approach, maybe there is a way to pre-generate it at compile time in the case where the .qml files are linked in to the executable as a resource. I'm not sure how common this is though.

Instead of hashing at runtime, I'd be happy to see QML doing hashing at build-time as well as it avoids the runtime performance penalty completely, but this might be far more complex implementation wise as it would change the Qt build process to add the hash as some kind of metadata as a final step. I have right now no idea how to tackle this, although I like this approach from a theoretical perspective.

> There are also some [disk cache environment variables](https://doc.qt.io/qt-5/qmldiskcache.html). Caching could be turned off by default or a cache path could be generated which includes the derivation path and these variables could be set by `wrapQtAppsHook`. I'm not sure how close this is to the listed not viable approach of "wrap every application potentially affected by this with a script that clears out the relevant directory".

AFAIK this will generate a new user-specific cache directory for each build on the first application startup which won't be cleaned up in any way, so users will end up accumulating huge caches over time which they'll have to clean up manually.

> Alternately I would support mixing the .qml file's canonical absolute path into the hash key as Thiago Macieira seemed to believe it was already done. This wouldn't work for projects built through Qt Creator or help other distros, but it would align more with upstream and solve the problem completely on Nix.

IIRC this was something I found out not to be the case [verification needed] and it wasn't the absolute path that was used. Furthermore, this won't help with embedded QML resources which are loaded via `qrc:///`, referring to QML resources relative to the project's root.
