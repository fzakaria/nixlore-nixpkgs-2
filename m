From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] [20.09] Staging
Date: Tue, 09 Feb 2021 12:39:45 +0000
Message-ID: <112373.c775907733@nixpkgs.nixlore.dev>
In-Reply-To: <112373@nixpkgs.nixlore.dev>
References: <112373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112373#issuecomment-775907733
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@roberth The breakage is not because of a minor `openblas` update but rather due to the fact that `openblas` now splits its outputs into `out` and `dev` (CC @jonringer, 7902256cfd1aeec4867e9f3f2fe30b05f6c151b1). Is that really a change that should be ported back to stable?
In any case commit 8b02ff6b8eeb4896276c8777003736598a78d30d fixes the handling of `openblas` split outputs for `openmolcas`. If you cherry-pick that commit it should work again.
