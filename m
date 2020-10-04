From: "twhitehead" <twhitehead@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.Theano: set NIX_ENFORCE_PURITY=0 for invocation of wrapped compiler
Date: Sun, 04 Oct 2020 18:51:43 +0000
Message-ID: <99516.c703299201@nixpkgs.nixlore.dev>
In-Reply-To: <99516@nixpkgs.nixlore.dev>
References: <99516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99516#issuecomment-703299201
X-GitHub-Login: twhitehead
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, the compiler environment wouldn't be fully stripped. It would be the build environment variables stripped of any variables set to absolute paths other than those under `$NIX_STORE`. That is, the command
```
declare -xp
```
prints all the bash `declare` command required to restore the exported environment. The sed line then removes exported environment variables from that that aren't of the form

* `<absolute path starting with $NIX_STORE>` or
* `<not an absolute path>`

which is what gets put at the start of the gcc wrapper script.

Still, it is a bit of an approximation though. From the [gcc environment variables page](https://gcc.gnu.org/onlinedocs/gcc/Environment-Variables.html), you can see there are both environment variables you wouldn't want leaking to the compiler (e.g., `LIBRARY_PATH`, `CPATH`, `C_INCLUDE_PATH`, etc.) and some that should (e.g., `TMPDIR`). And that is just gcc. You have to also consider the compiler could be clang.

This is what makes hijacking the existing nix purity filtering system seem so tempting.
