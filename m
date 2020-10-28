From: "tsmanner" <tsmanner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GCC with -r fails on gcc 8 and earlier
Date: Wed, 28 Oct 2020 20:48:55 +0000
Message-ID: <101956.c718200148@nixpkgs.nixlore.dev>
In-Reply-To: <101956@nixpkgs.nixlore.dev>
References: <101956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101956#issuecomment-718200148
X-GitHub-Login: tsmanner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `-c` flag works as long as there is only one source file per object file.  My real-world use case is an environment where multiple `.cpp` files are used to define functions in a single `.h`.  At some point, before the end of compilation, I would like to be able to describe intermediate object files that contain one class, so that large implementation files can be easily split apart.

More to the point, using just `-c` and creating separate `.o` files for each source file and then only linking one time at the very end would be a hack to get me going, and not a solution to the problem.  The fact is that gcc9 from nixpkgs works, and invoking impure `g++` on a Debian system in this way also works.
