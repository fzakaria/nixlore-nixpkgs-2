From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xorg.xinit: fix cross-compiling
Date: Wed, 20 Oct 2021 16:34:10 +0000
Message-ID: <141903.c947838071@nixpkgs.nixlore.dev>
In-Reply-To: <141903@nixpkgs.nixlore.dev>
References: <141903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141903#issuecomment-947838071
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Artturin the problem stems from `cpp`'s builtin macros replacing "linux" in the Nix path passed in the `XSERVER` macro:
```bash
echo | cpp -E -dM | grep "#define [^_]"
#define unix 1
#define linux 1
```
I've pushed a fix.
