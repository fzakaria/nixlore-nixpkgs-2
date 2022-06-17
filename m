From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_llvmPackages/libllvm:_do_not_include_static_arc?= =?utf-8?q?hives_when_shared_is_r=E2=80=A6?=
Date: Fri, 17 Jun 2022 10:12:01 +0000
Message-ID: <162607.c1158722685@nixpkgs.nixlore.dev>
In-Reply-To: <162607@nixpkgs.nixlore.dev>
References: <162607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162607#issuecomment-1158722685
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@waldheinz This change caused `llvm-config{,-native}` to stop finding the static libraries when looking for them. Can you ~~either adapt `llvm-config.patch` (I *think* that should be all that's necessary) or~~ create a revert of this PR?

Edit: I forgot how this changed, patching llvm-config won't really work (or shouldn't) anymore, we need to either make LLVM install into different directories using it's CMake flags and nothing else.
