From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghc8107: fix seperate bin outputs on aarch64-darwin
Date: Fri, 21 Jan 2022 22:48:03 +0000
Message-ID: <154046.c1018920075@nixpkgs.nixlore.dev>
In-Reply-To: <154046@nixpkgs.nixlore.dev>
References: <154046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154046#issuecomment-1018920075
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> One thought I did have: Presumably this same issue exists on `aarch64-linux` too. Should we also be applying this fix for that system?

No, it's no problem there. The issue is with the `aarch64-darwin` LLVM backend *specifically* which doesn't support any sort of dead code elimination (i.e. SplitSections). This is because Darwin uses Mach-O executables, the LLVM backend only (?) seems to support SplitSections for ELF.
