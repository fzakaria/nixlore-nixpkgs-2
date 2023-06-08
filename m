From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] release-notes: add autoPatchelfHookWithLibgcc, explain libgcc changes
Date: Thu, 08 Jun 2023 20:23:48 +0000
Message-ID: <232000.c1583289528@nixpkgs.nixlore.dev>
In-Reply-To: <232000@nixpkgs.nixlore.dev>
References: <232000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232000#issuecomment-1583289528
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> By the way, why `or null`?

Because `stdenv.cc` might not have a `libgcc` output.  Two cases come to mind:

1. Future: using a non-gcc compiler (clang?)
2. Current: even our gcc does not *always* create a `libgcc` output.  [Here](https://github.com/NixOS/nixpkgs/blob/cc4e1f69ed9c4cce1abc6a9ef0a91b71c4a52004/pkgs/development/compilers/gcc/common/libgcc.nix#L9-L13) are the current conditions which cause its creation, but these may (and almost certainly will) change in the future.
