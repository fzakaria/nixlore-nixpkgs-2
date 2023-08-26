From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cosmic-{comp,panel,applets}: init
Date: Sat, 26 Aug 2023 08:46:40 +0000
Message-ID: <251365.r1596738913@nixpkgs.nixlore.dev>
In-Reply-To: <251365@nixpkgs.nixlore.dev>
References: <251365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251365#pullrequestreview-1596738913
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM but the changes below are needed in order for cross compilation to work.  Up to you whether to apply them here, or else leave them to a follow-up PR:

- https://github.com/NixOS/nixpkgs/pull/251555

Only major question/concern: I think using `patchelf` instead of `RUSTFLAGS` will be less of a headache in the long run -- unless there's some reason why we can't use `patchelf --add-needed`?

With the changes below:

Built successfully on:
- [x]  `x86_64-linux`
- [x] `aarch64-linux` (cross from `x86_64-linux`)

These require setting the `use_bindgen` feature flag on `drm-sys`, which `cargo` can't do (but `crate2nix` can!) because it is an **in**direct dependency:  
- [ ] `powerpc64le-linux` 
- [ ] `mips64el-linux` mixed `n32`/`64`  (cross from `x86_64-linux`)

Reviewed-by: ghost <ghost@users.noreply.github.com>
