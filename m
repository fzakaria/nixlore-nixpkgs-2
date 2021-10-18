From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fix pkgsMusl.rustc build
Date: Mon, 18 Oct 2021 16:40:44 +0000
Message-ID: <141972.c945960800@nixpkgs.nixlore.dev>
In-Reply-To: <141972@nixpkgs.nixlore.dev>
References: <141972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141972#issuecomment-945960800
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Switched to draft status since this is not really useful on its own and the remaining fixes are still WIP.

See https://github.com/yu-re-ka/nixpkgs/commit/c3ff9944c85d4e6fb88acda60cf1500ae3be4ba5
We need patches on rustc or it will produce binaries that segfault, because in the Rust world it is assumed that musl => statically linked and bundled libc.
Also need to build cargo with our own rustc (the one with patches) instead of the binary one, or it won't build.
