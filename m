From: "waldheinz" <waldheinz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_llvmPackages/libllvm:_do_not_include_static_arc?= =?utf-8?q?hives_when_shared_is_r=E2=80=A6?=
Date: Fri, 04 Mar 2022 21:37:50 +0000
Message-ID: <162607.c1059550126@nixpkgs.nixlore.dev>
In-Reply-To: <162607@nixpkgs.nixlore.dev>
References: <162607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162607#issuecomment-1059550126
X-GitHub-Login: waldheinz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see, this is a bit exciting. So if there is a consensus that this might be a good idea I'll work on this a bit more to reduce code duplication in `nixpkgs` and address the same issue in clang (and maybe other derivations under llvmPackages; I'll have a look where it applies).

But before I invest my time on this I'd like to know if this is "the way to go" in general.

I stumbled upon this because `llvm.lib` is a big dependency of `mesa-drivers`, so reducing it to a third of it's original size may be of benefit for quite some people. Reducing the size of `clang` benefits much fewer installations, but it's something.
