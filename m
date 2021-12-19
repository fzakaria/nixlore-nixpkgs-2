From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildRustCrate: Fix some things for cross builds
Date: Sun, 19 Dec 2021 23:10:15 +0000
Message-ID: <138321.c997479159@nixpkgs.nixlore.dev>
In-Reply-To: <138321@nixpkgs.nixlore.dev>
References: <138321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138321#issuecomment-997479159
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here is the function that does the linker inference: https://github.com/rust-lang/rust/blob/a41a6925badac7508d7a72cc1fc20f43dc6ad75e/compiler/rustc_codegen_ssa/src/back/link.rs#L1053. It looks like the linker flavor won't be inferred correctly unless the linker ends in `-gcc` (rather than `-cc`). It also doesn't know anything about prefixed linkers.

It looks like we could make rustc automatically use a prefixed linker by setting the `default-linker` bootstrap option, but this might prevent `build.rs` scripts from building correctly.
