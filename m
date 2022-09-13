From: "tpwrules" <tpwrules@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Qt/KDE applications segfault on start due to stale qmlcache
Date: Tue, 13 Sep 2022 01:05:33 +0000
Message-ID: <177720.c1244763504@nixpkgs.nixlore.dev>
In-Reply-To: <177720@nixpkgs.nixlore.dev>
References: <177720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/177720#issuecomment-1244763504
X-GitHub-Login: tpwrules
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Qt maintainer Thiago Macieira has told me on IRC essentially that, on the contrary, it is Nix which is fundamentally broken for having a fixed mtime, and this proposed patch would not be accepted upstream due to the speed penalty of having to read in and hash every .qml file every startup. I don't know if his opinions are similar to the rest of the Qt project's, but it is a valid data point.

I will try to test your patch next week or so and see if it solves my problems with qmlcaches and Qt Creator projects. I think using the content hash is the obviously correct approach, maybe there is a way to pre-generate it at compile time in the case where the .qml files are linked in to the executable as a resource. I'm not sure how common this is though.

There are also some [disk cache environment variables](https://doc.qt.io/qt-5/qmldiskcache.html). Caching could be turned off by default or a cache path could be generated which includes the derivation path and these variables could be set by `wrapQtAppsHook`. I'm not sure how close this is to the listed not viable approach of "wrap every application potentially affected by this with a script that clears out the relevant directory".

Alternately I would support mixing the .qml file's canonical absolute path into the hash key as Thiago Macieira seemed to believe it was already done. This wouldn't work for projects built through Qt Creator or help other distros, but it would align more with upstream and solve the problem completely on Nix.
