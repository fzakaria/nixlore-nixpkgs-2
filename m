From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xorg.xinit: fix cross-compiling
Date: Wed, 20 Oct 2021 17:29:25 +0000
Message-ID: <141903.c947884589@nixpkgs.nixlore.dev>
In-Reply-To: <141903@nixpkgs.nixlore.dev>
References: <141903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141903#issuecomment-947884589
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @Artturin the problem stems from `cpp`'s builtin macros replacing "linux" in the Nix path passed in the `XSERVER` macro:
> 
> ```shell
> echo | cpp -E -dM | grep "#define [^_]"
> #define unix 1
> #define linux 1
> ```
> 
> I've pushed a fix.

could that be fixed globally so that other programs (if any) that have the problem won't have to patch it
