From: "rb2k" <rb2k@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zstd: fix 1.5.0 tests on darwin
Date: Sat, 24 Jul 2021 02:32:31 +0000
Message-ID: <131289.c885988418@nixpkgs.nixlore.dev>
In-Reply-To: <131289@nixpkgs.nixlore.dev>
References: <131289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131289#issuecomment-885988418
X-GitHub-Login: rb2k
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For me, the version of “stat” that nix provides (and which is in PATH) will fail during the doCheck phase tests because it doesn’t understand the format string. 

The native macOS stat does understand it, hence the tests working upstream on vanilla macOS.

This is basically exactly the same problem that the current patch is fixing, just for an additional invocation that got added as part of the 1.5.0 release.

This is on my laptop on Big Sur 11.5 and on our CI machines on 11.3.

Given the existing patch, I can see how it would make sense that it’ll fail.

are you cross compiling somehow? (Disables the tests)
