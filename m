From: "antifuchs" <antifuchs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] emacs: Make gccemacs build on darwin
Date: Sat, 08 Aug 2020 14:44:40 +0000
Message-ID: <94637.c670937116@nixpkgs.nixlore.dev>
In-Reply-To: <94637@nixpkgs.nixlore.dev>
References: <94637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94637#issuecomment-670937116
X-GitHub-Login: antifuchs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So as far as I can tell, on Darwin you must pass linker options (especially the ones used to find libgccjit) to `ld` via command-line args, and the `LIBRARY_PATH` env variable does nothing, even with wrapper scripts. That complicates post-install AOT compilation a bit. I filed an [enhancement request](https://debbugs.gnu.org/cgi/bugreport.cgi?bug=42761) with the gnu emacs tracker, to let users [set driver options](https://gcc.gnu.org/onlinedocs/jit/topics/contexts.html#c.gcc_jit_context_add_driver_option), but until then I don't think this can work... unless we build & ship a custom wrapper script.
