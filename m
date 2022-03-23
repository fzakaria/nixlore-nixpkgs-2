From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] treewide: autoPatchelfHook / fixDarwinDylibNames only on Linux / Darwin
Date: Wed, 23 Mar 2022 21:02:55 +0000
Message-ID: <163924.c1076817796@nixpkgs.nixlore.dev>
In-Reply-To: <163924@nixpkgs.nixlore.dev>
References: <163924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163924#issuecomment-1076817796
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Checked abunch of packages that were using `autoPatchelfHook` on Darwin and cleaned up what I could (mostly marking stuff as exclusive/broken).

`nixpkgs-review` on `x86_64-darwin` says that this updates 27600+ packages… I tested `hello` (so Darwin isn't completely broken) and `ldc` (supposed to use `autoPatchelfHook` on Linux & `fixDarwinDylibNames` on Darwin for bootstrapping; fails on master, builds with this).
