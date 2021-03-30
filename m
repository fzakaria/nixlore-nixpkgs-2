From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: Support aarch64-android using minimal prebuilt components
Date: Tue, 30 Mar 2021 15:33:35 +0000
Message-ID: <117591.c810359458@nixpkgs.nixlore.dev>
In-Reply-To: <117591@nixpkgs.nixlore.dev>
References: <117591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117591#issuecomment-810359458
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So `bareMetal` is supposed to mean not "we haven't yet built a libc with syscalls" but "we will never build a libc with syscalls": it's about the end goal not the bootstrap order. So those flags should be put back in place. Instead, we'll want to had something like
`haveLibc = stdenv.cc.libc != null` and use that to control whether `"-DCMAKE_C_FLAGS=-nodefaultlibs"` is included.
