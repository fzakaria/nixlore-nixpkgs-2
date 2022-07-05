From: "eliasp" <eliasp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Qt/KDE applications segfault on start due to stale qmlcache
Date: Tue, 05 Jul 2022 17:35:11 +0000
Message-ID: <177720.c1175322822@nixpkgs.nixlore.dev>
In-Reply-To: <177720@nixpkgs.nixlore.dev>
References: <177720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/177720#issuecomment-1175322822
X-GitHub-Login: eliasp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Qt ties cache invalidation only to file modification time.

…which is pretty useless, when all file mtimes in the Nix store are 1970-01-01 (for good reasons) :shrug: 

> @eliasp What if we included the entire input filename when computing the hash? That would implicitly include the derivation hash, unless I'm missing something.

That's probably ultimately the lesser problem - finding something that's unique for this use-case - but yeah, the canonical filepath might work just fine!
I'm still struggling a bit with where to exactly hook into Qt/QML to achieve this - if you have ideas, feel free to give it a try! 

But when actually using the filepath as suggested by you, this could actually work with a single central modification in Qt/QML without having to inject this into each and every QML-based application, as the QML cache logic already evaluates the file for getting the mtime, so we'd just have to change the mtime input to a filepath input.
