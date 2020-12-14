From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging] rust: cleanup, use correct llvm version
Date: Mon, 14 Dec 2020 12:06:31 +0000
Message-ID: <106886.c744397042@nixpkgs.nixlore.dev>
In-Reply-To: <106886@nixpkgs.nixlore.dev>
References: <106886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106886#issuecomment-744397042
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I've also removed bootstrap override for clang based stdenv, which should be unnecessary, I didn't test it.

Fails to build on darwin.

```
  = note: dyld: Symbol not found: __ZN4llvm14FoldingSetBase6anchorEv
            Referenced from: /nix/store/xkwl96h8ls93ggcm3xm02qij7vm7bww5-clang-7.1.0/bin/clang
            Expected in: /nix/store/4y4l10w5xclx0w27ddixnxcjzszw380h-rustc-bootstrap-1.47.0/lib/libLLVM.dylib
           in /nix/store/xkwl96h8ls93ggcm3xm02qij7vm7bww5-clang-7.1.0/bin/clang

```
