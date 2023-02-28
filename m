From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] draft: per-dso .so resolution cache on glibc
Date: Tue, 28 Feb 2023 16:31:55 +0000
Message-ID: <207893.rc1120368262@nixpkgs.nixlore.dev>
In-Reply-To: <207893.rc1113660812@nixpkgs.nixlore.dev>
References: <207893@nixpkgs.nixlore.dev> <207893.rc1113660812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207893#discussion_r1120368262
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/patchelf/ldcache.patch b/pkgs/development/tools/misc/patchelf/ldcache.patch
> @@ -0,0 +1,334 @@
> [...]
> ++    //   - update note
> ++    //   - set-interpreter with note in place (initramfs extra-utils)
> ++    //   - set-rpath with note in place (initramfs extra-utils)
> ++    for (; rdi(dyn->d_tag) != DT_NULL; dyn++) {
> ++        if (rdi(dyn->d_tag) == DT_NEEDED) {
> ++            needed.emplace_back(strTab + rdi(dyn->d_un.d_val));
> ++        } else if (rdi(dyn->d_tag) == DT_RUNPATH) {
> ++            runpath = splitColonDelimitedString(strTab + rdi(dyn->d_un.d_val));

no, that would change the resolution order. imagine a runpath `$ORIGIN:/some/dep`, where both contain a `libfoo.so` and the program also needs a `libfoo.so`. we have to make a note of some kind that `$ORIGIN` must be visited, otherwise we'd not use the one from `$ORIGIN`, counter to the normal resolution order
