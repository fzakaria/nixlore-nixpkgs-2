From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rust-analyzer: 2021-08-09 -> 2021-08-16
Date: Mon, 16 Aug 2021 13:17:34 +0000
Message-ID: <134300.c899502832@nixpkgs.nixlore.dev>
In-Reply-To: <134300@nixpkgs.nixlore.dev>
References: <134300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134300#issuecomment-899502832
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was just a little surprised by the esbuild inclusion, but it looks like they removed rollup in favor of esbuild
https://github.com/rust-analyzer/rust-analyzer/commit/463860439f2c02187793c2d43b649c184a270a9f#diff-9d0d5bb068560b621fd1e980e53c9edaaf9966629337a02732fb4724ce1b108e

The one problem I see with including the binary first, is that you might not use the same version that they use. esbuild is updated relatively frequently and is pre 1.0, so an upgrade of esbuild might break this.

In practice, it's not an issue yet, and I haven't seen any breakage in esbuild recently. So I would say it's fine to keep as is and if we encounter breakage, we can just be reactive about it.

let me test quickly.
