From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cosmic-{comp,panel,applets}: init
Date: Sat, 26 Aug 2023 10:15:23 +0000
Message-ID: <251365.c1694250181@nixpkgs.nixlore.dev>
In-Reply-To: <251365@nixpkgs.nixlore.dev>
References: <251365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251365#issuecomment-1694250181
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Modifying the binary after the fact, rather than just having the linker generate what we want in the first place, feels like way more of a hack/headache to me.

Well yes, if `cargo`/`just` gave us a way to ask for exactly that, sure.

Anyways, going the environment variable route, we really should use one that applies only to linking, and only on the `hostPlatform`; either:

- `NIX_CFLAGS_LINK_${suffixSalt}` or
- `CARGO_TARGET_*_RUSTFLAGS` with `-Clink-arg=`

It does seem weird that, for native builds, any tools built by `build.rs` (like `bindgen`) will be linked against `libEGL` and `libwayland-client` -- even with the change above.  But I guess it can't hurt.
