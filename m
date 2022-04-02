From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libtool: fix /usr/bin/file impurity affecting cross-compilation
Date: Sat, 02 Apr 2022 02:37:06 +0000
Message-ID: <166722.c1086507053@nixpkgs.nixlore.dev>
In-Reply-To: <166722@nixpkgs.nixlore.dev>
References: <166722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166722#issuecomment-1086507053
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 2\. fix `libtool.m4` in the libtool package

This has been [fixed upstream](https://git.savannah.gnu.org/cgit/libtool.git/commit/?h=branch-1-5&id=da2e352735722917bf0786284411262195a6a3f6) in libtool 2.4.7.

However this still does not solve the problem of the fact that the old `libtool.m4` is already vendored into an immense number of packages, some of which will not `autoreconf` properly with the latest version.
