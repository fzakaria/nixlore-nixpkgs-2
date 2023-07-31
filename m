From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc: revert "do not install sys-include headers for cross-compilers."
Date: Mon, 31 Jul 2023 21:31:24 +0000
Message-ID: <245550.c1659194667@nixpkgs.nixlore.dev>
In-Reply-To: <245550@nixpkgs.nixlore.dev>
References: <245550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245550#issuecomment-1659194667
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Caused bootstrap failure on `aarch64-linux`: #246147 .Looks like it exposed use of old `libgcc` against new `libstdc++` headers.

This turned out to be due to parallel stripping, rather than `libgcc`:

- https://github.com/NixOS/nixpkgs/pull/246164
