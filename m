From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] anki: 2.1.15 -> 2.1.60
Date: Fri, 17 Mar 2023 11:32:42 +0000
Message-ID: <221229.c1473697432@nixpkgs.nixlore.dev>
In-Reply-To: <221229@nixpkgs.nixlore.dev>
References: <221229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221229#issuecomment-1473697432
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ditched the old ankisyncd because it wasn't compatible with the android app, but conversely some people might care about the old protocol (because e.g. fedora's anki package is also on 2.1.15 and will not work with the new one iirc? breakage goes both way, right?)

Either way if we remove ankisyncd I think the ideal replacement would be the rust one you just linked, anki has a gazillion dependencies that aren't needed on a server and having a lighter package would be nice.
If it's hard to build anki's built in one is probably ok as well, but I just had a look and anki-sync-server-rs looks very straightforward to build (it requires anki's sources, but doesn't use its horrible build system and is just a cargo build).
It'll break the module regardless (users, data), but I guess people can live with resyncing from their client if they know about it.
