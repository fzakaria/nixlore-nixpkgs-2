From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Remove KVM assumption
Date: Tue, 02 May 2023 15:22:42 +0000
Message-ID: <229361.r1409345522@nixpkgs.nixlore.dev>
In-Reply-To: <229361@nixpkgs.nixlore.dev>
References: <229361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229361#pullrequestreview-1409345522
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Your commit message says:

> The benefit of using KVM here is small: A small performance improvement
at cost of portability and reproducibility.

But this does not match at all what I have observed. Qemu software-emulating x86_64 on x86_64 without KVM is multiple times slower and I have seen people run into timeouts when running NixOS tests and the likes without KVM (exactly because it did a fallback to emulation instead of KVM it was very hard to debug why this test fails on one machine but succeeds on the other!).

If reproducibility and purity was really the goal, we would have to _always_ disable KVM even when it is available. But this is so much slower that we don't want to do that.
