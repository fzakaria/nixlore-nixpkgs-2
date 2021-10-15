From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_pkgsStatic.llvmPackages=5F{5,6,7}.compiler-rt:_?= =?utf-8?q?fix_musl_patches_after_c=E2=80=A6?=
Date: Fri, 15 Oct 2021 01:26:15 +0000
Message-ID: <141397.r780388027@nixpkgs.nixlore.dev>
In-Reply-To: <141397@nixpkgs.nixlore.dev>
References: <141397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141397#pullrequestreview-780388027
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Nice work, looks great!

I see the darwin rebuilds are because the glibc-only sys-ustat.patch is now unconditional. The patch is appropriately guarded so it doesn't change the behavior on non-glibc systems, and we generally prefer unconditional patching (exactly to avoid issues like this PR is addressing!). So this looks good to me.

Reviewed-by: r-burns <r-burns@users.noreply.github.com>
