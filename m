From: "joshchngs" <joshchngs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libcxx: link correct libcxxabi version
Date: Mon, 21 Nov 2022 09:51:09 +0000
Message-ID: <201268.c1321785447@nixpkgs.nixlore.dev>
In-Reply-To: <201268@nixpkgs.nixlore.dev>
References: <201268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201268#issuecomment-1321785447
X-GitHub-Login: joshchngs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm still a bit unclear on the release model tbh, but as long as it goes into one of the cached nixpkgs branches I'm good.

However if it can go in I think it should. Any packages built with a libcxxStenv, with any LLVM version apart from 11 will have runtime bugs. There may be others, but the bug I hit looks like:

- throw exception
- catch(...)
- std::current_exception() == nullptr

This happens because the libcxxabi BSS segment gets loaded twice, once from each linked version, and the TLS references in the __cxa_ machinery resolve different addresses for the key/flag storage in throw code Vs catch code.
