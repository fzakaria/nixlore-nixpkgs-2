From: "eliasp" <eliasp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Qt/KDE applications segfault on start due to stale qmlcache
Date: Sun, 19 Jun 2022 18:33:48 +0000
Message-ID: <177720.c1159789739@nixpkgs.nixlore.dev>
In-Reply-To: <177720@nixpkgs.nixlore.dev>
References: <177720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/177720#issuecomment-1159789739
X-GitHub-Login: eliasp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IMHO, the lifetime of qmlcache objects should be bound to the derivation - so any change to any of the inputs of an application would invalidate older cache objects.

I'm just digging through the Qt docs regarding the QML Disk Cache - trying to find out whether and how this could achieved, but IMHO everything else is either hackish or bound to fail sooner or later.

I feel like the place to handle this (mostly guessing, I don't know enough about the Qt/QML internals) that the [`QHash`](https://github.com/qt/qtdeclarative/blob/0dc4fd240a2897c5c443a0ef6d84c416843e4938/src/qmlcompiler/qqmljscompiler.cpp#L229) usage in [`qCompileQmlFile`](https://github.com/qt/qtdeclarative/blob/0dc4fd240a2897c5c443a0ef6d84c416843e4938/src/qmlcompiler/qqmljscompiler.cpp#L190-L346) might be the right place to handle this on a Qt level, but I'm struggling right now to imagine how an application's build-ID/derivation-hash/… could be passed into this.
