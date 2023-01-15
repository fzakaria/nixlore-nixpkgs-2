From: "puetzk" <puetzk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] qtcreator: 5.0.3 -> 9.0.1
Date: Sun, 15 Jan 2023 00:04:08 +0000
Message-ID: <189504.c1382969643@nixpkgs.nixlore.dev>
In-Reply-To: <189504@nixpkgs.nixlore.dev>
References: <189504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189504#issuecomment-1382969643
X-GitHub-Login: puetzk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> do we need [litehtml](https://github.com/litehtml/litehtml)? to generate docs?

Not to generate them, but rather to view them in the IDE's help window or context-sensntive help. By default QtCreator's build system should bring in https://code.qt.io/cgit/playground/qlitehtml.git/ as a git submodule and build it as part of building qt creator, but that should happily use a system litehtml (which nixpkgs appears to already have: https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/libraries/litehtml/default.nix) as long as find_package works.

https://github.com/qt-creator/qt-creator/blob/master/.gitmodules#L12-L14
