From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixpkgs-manual-mmdoc, nixos-manual-mmdoc: init
Date: Thu, 31 Dec 2020 17:33:31 +0000
Message-ID: <108063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108063
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a prototype Markdown manual renderer that has as few dependencies as possible. We might wish to have something like this because it would limit the build closure required for building the manuals, which is most important for NixOS.

The only dependencies are:
* [mmdoc](https://github.com/ryantm/mmdoc) - My C wrapper around cmark-gfm for making documentation
* [cmark-gfm](https://github.com/github/cmark-gfm) - a C implementation of the CommonMark spec with additional GitHub-flavored Markdown extensions
* xxd
* fastJson
* libzip

It uses assets from
* fuse.js
* highlight.js

Another benefit of this minimal approach is the manual can be rendered very quickly. cmark claims it can render War and Peace in 100 ms. 

## [Try the Live demo!](http://ryantm.github.io/nixpkgs/)

## Try it yourself

* Checkout this branch
* nix run .#nixpkgs-manual-mmdoc-watch
* visit `http://localhost:8000/` in your web browser

---
GitHub: https://github.com/NixOS/nixpkgs/pull/108063
base-commit: 24025052f8dbb2544f40d9747aa95f01e8ab57ec
