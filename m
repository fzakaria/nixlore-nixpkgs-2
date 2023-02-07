From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "rustPlatform.bindgenHook: use the same clang/libclang as rustc"
Date: Tue, 07 Feb 2023 05:17:08 +0000
Message-ID: <215060.rc1098186698@nixpkgs.nixlore.dev>
In-Reply-To: <215060.patch.e2b092fc52c7@nixpkgs.nixlore.dev>
References: <215060@nixpkgs.nixlore.dev> <215060.patch.e2b092fc52c7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215060#discussion_r1098186698
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/hooks/default.nix b/pkgs/build-support/rust/hooks/default.nix
> @@ -126,8 +127,8 @@ in {
>      bindgenHook = callPackage ({}: makeSetupHook {

If anyone wants to try this again later, the real problem is with libcxx; the cross-compilation issue can be easily fixed by adding `rustc` to `bindgenHook`'s `callPackage` arguments.

Arguably, it would make sense to make that change here as well, since it makes it possible to override the clang version used by `bindgenHook`, but I'd be fine keeping this as a pure revert. In this case the change would look like:
```suggestion
    bindgenHook = callPackage ({ clang }: makeSetupHook {
```
