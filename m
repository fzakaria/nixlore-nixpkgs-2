From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Qt/KDE applications segfault on start due to stale qmlcache
Date: Tue, 05 Jul 2022 16:17:38 +0000
Message-ID: <177720.c1175243053@nixpkgs.nixlore.dev>
In-Reply-To: <177720@nixpkgs.nixlore.dev>
References: <177720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/177720#issuecomment-1175243053
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do we know why this cache becomes stale/does not get invalidated properly?

Yes: Qt ties cache invalidation only to file modification time.

> I'm struggling right now to imagine how an application's build-ID/derivation-hash/… could be passed into this.

@eliasp What if we included the entire input filename when computing the hash? That would implicitly include the derivation hash, unless I'm missing something.
