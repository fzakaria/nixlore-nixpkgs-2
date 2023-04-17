From: "rrbutani" <rrbutani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clang_15: fix build!=(host==target) cross compilation
Date: Mon, 17 Apr 2023 06:29:21 +0000
Message-ID: <226551.r1387351586@nixpkgs.nixlore.dev>
In-Reply-To: <226551@nixpkgs.nixlore.dev>
References: <226551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226551#pullrequestreview-1387351586
X-GitHub-Login: rrbutani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Thanks for this PR! I definitely dropped the ball on making sure we didn't break cross in #194634.

---

This looks good; I left some notes with minor nits.

Could you also apply these changes to `llvmPackages_git`? I believe the `llvmPackages_git` version on `master` is [just slightly](https://github.com/NixOS/nixpkgs/pull/222894/files#diff-27167e96a78fcc0b0f00439771e579fc7a26624cf0dc146886cf513d2929ae73L25) too old to pick up llvm/llvm-project@18b4a8bcf3553174f770f09528c9bd01c8cebfe7 so `clang-tidy-confusable-chars-gen` won't exist and the build will fail but it's fine; we're bumping `llvmPackages_git` to 15.0.7 shortly: #222894.
