From: "jeff-hykin" <jeff-hykin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] glibc: implement `LD_FALLBACK_PATH` environment variable
Date: Sat, 02 Mar 2024 14:21:11 +0000
Message-ID: <248547.c1974808492@nixpkgs.nixlore.dev>
In-Reply-To: <248547@nixpkgs.nixlore.dev>
References: <248547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248547#issuecomment-1974808492
X-GitHub-Login: jeff-hykin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> One thing I'm currently still trying (on and off, due to lack of time) is wrapping the Python interpreter in something like:
> 
> ```shell
> ${stdenv.cc.libc}/lib/ld-linux.so.2 --library-path "${nix-env}/lib" "${python}/bin/python" "$@"
> ```

For venv, I've been globbing everything in `venv/lib/**/*.so` then running `patchelf --set-rpath ${stdenv.cc.libc} ${eachSoFile}` (along with unsetting library path). Its been shockingly effective, mostly because it seems way to aggressive and I didn't expect it to work at all, but its helped with ~4 very different projects now.

That said, I still hit a `libpng.so` issue last week from python pillow/PIL. So its not bullet proof, just seems to help with glibc.
