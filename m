From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rust: cargo: Use rustc and cargo built on Build for cross-compiling
Date: Fri, 04 Aug 2023 00:10:59 +0000
Message-ID: <176694.c1664784090@nixpkgs.nixlore.dev>
In-Reply-To: <176694@nixpkgs.nixlore.dev>
References: <176694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176694#issuecomment-1664784090
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This does not work with the current version of Rust. The compiler even after being copied to the new location is still looking for core crate exclusively in its original path, and this seems to be the compiled in sysroot (`rustc --print sysroot`).
Once more a wakeup call for someone to come up with a rustc wrapper ;)

We can still work around this however, by rewriting this reference in the binary to the new $out. But for that, the derivation name length has to match.
