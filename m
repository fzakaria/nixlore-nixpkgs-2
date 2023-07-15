From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wayland-protocols: 1.31 -> 1.32
Date: Sat, 15 Jul 2023 07:01:19 +0000
Message-ID: <243095.c1636692669@nixpkgs.nixlore.dev>
In-Reply-To: <243095@nixpkgs.nixlore.dev>
References: <243095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243095#issuecomment-1636692669
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bisect says 7247d3fe7c4f2e6eb32967e0a24e664afdcbed5d `wayland-protocols: 1.31 -> 1.32` broke `foot` build on `staging`:

```
$ nix build --no-link -f. foot -L
...
foot> ../wayland.c: In function 'xdg_toplevel_configure':
foot> ../wayland.c:655:9: error: enumeration value 'XDG_TOPLEVEL_STATE_SUSPENDED' not handled in switch [-Werror=switch]
foot>   655 |         switch (*state) {
foot>       |         ^~~~~~
foot> cc1: all warnings being treated as errors
```
