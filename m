From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Document how to craft an environment with overridden glibc
Date: Thu, 08 Jul 2021 02:12:39 +0000
Message-ID: <129595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/129595
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm having trouble testing new glibc features, and I think this should be documented in the manual:

How can I create a nix-shell environment where my custom-overridden glibc is used?

For example, I tried:
```sh
nix-shell --expr 'with import <nixpkgs> {}; glibc.overrideAttrs (old: { configureFlags = (old.configureFlags or []) ++ [ "--enable-static-pie" ]; })'
```
But when I use `gcc` in that shell, it still uses the old, unoverridden `glibc`, so putting the overridden one into `-p` is not enough for gcc or whatever to pick it up.

So I was wondering how to craft an environment in which it is picked up.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/129595
