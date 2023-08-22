From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Sphinx: 5.3.0 -> 7.1.2
Date: Tue, 22 Aug 2023 21:08:45 +0000
Message-ID: <249230.c1688935362@nixpkgs.nixlore.dev>
In-Reply-To: <249230@nixpkgs.nixlore.dev>
References: <249230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249230#issuecomment-1688935362
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can see a path forward here.

First, upstream in https://github.com/sphinx-doc/sphinx/issues/11495 updated and released many extensions that now use implicit namespaces, and we can try to pull those in.

For the ones that are remaining, https://github.com/NixOS/nixpkgs/pull/250830 opened my eyes to `pythonNamespacesHook`, which more elegantly removes the extraneous `nspkg.pth` files that break legacy and implicit namespaces living together.

https://github.com/NixOS/nixpkgs/pull/244625 has a record of the packages that I found were involved.

I'm currently busy trying to fix all the breakages I introduced in https://github.com/NixOS/nixpkgs/pull/248866, so it will be a couple of days before I can get to this again. If in the meantime you'd like to take it on, please be my guest!
