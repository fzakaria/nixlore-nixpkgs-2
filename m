From: "rrbutani" <rrbutani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] clang_15: add nostdlibinc flag
Date: Thu, 23 Feb 2023 14:48:50 +0000
Message-ID: <217825.r1311470424@nixpkgs.nixlore.dev>
In-Reply-To: <217825@nixpkgs.nixlore.dev>
References: <217825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217825#pullrequestreview-1311470424
X-GitHub-Login: rrbutani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Thanks for fixing this! I realized [here](https://github.com/NixOS/nixpkgs/issues/191152#issuecomment-1429029003) that we actually do need this patch for `llvmPackages_15.clang` but hadn't gotten around to making the PR 🙂.

Good call on deduplicating the patch files, I'd missed that this one hadn't actually changed across LLVM 13+.

----

It'd be great to have a regression test for this somewhere but it's not super apparent to me where the right place would be (`cc-wrapper` tests ([not yet enabled for `llvmPackages_15`](https://github.com/NixOS/nixpkgs/pull/216273))? an extra passthru test on `libcxxStdenv`?) and that doesn't need to block this PR anyways.

Reviewed-by: rrbutani <rrbutani@users.noreply.github.com>
