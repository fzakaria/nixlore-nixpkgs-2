From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Haskell: support cross-compiling TemplateHaskell with GHC via -fexternal-interpreter
Date: Mon, 14 Aug 2023 10:28:18 +0000
Message-ID: <248979.c1677073531@nixpkgs.nixlore.dev>
In-Reply-To: <248979@nixpkgs.nixlore.dev>
References: <248979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/248979#issuecomment-1677073531
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, if you use `-fexternal-interpreter=qemu-user` and try cross with `build=x86_64-linux`, `host=aarch64-linux` and you'll get a segfault deep within the bowels of GHC.  Turns out they implemented their own custom dynamic linker (?!?! why !?!?!?! why why why???) which can't cope with qemu's slightly-not-exactly-like-linux memory layout.

There's a bug on the GHC bugtracker with lots of details.  I found it by searching for the failure I was seeing.
