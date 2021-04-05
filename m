From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gtk-doc + json-glib: fix cross-compilation
Date: Mon, 05 Apr 2021 20:52:45 +0000
Message-ID: <117914.c813643220@nixpkgs.nixlore.dev>
In-Reply-To: <117914@nixpkgs.nixlore.dev>
References: <117914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117914#issuecomment-813643220
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried building some packages with these changes (native x86-64):

- [x] xwayland
- [x] gtk3
- [x] flatpak

I guess that gives pretty good confidence this at least builds.

Also built:

- [x] pkgsCross.aarch64-multiplatform.gtk-doc
- [x] pkgsCross.aarch64-multiplatform.json-glib

Note that disabling gobject-introspection has some disadvantages, e.g. python apps using pygobject won't work / compile. However, I think it's a reasonable tradeoff considering some application are able to be cross-compiled when you disable introspection, and something is more than nothing.

In the future we could consider re-enabling introspection whenever we figure out how to properly cross-compile apps using introspection (see also https://github.com/NixOS/nixpkgs/pull/88222).
