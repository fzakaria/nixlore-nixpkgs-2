From: "avdv" <avdv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Building static-linux-musl binary with clang: gcc_eh library not found
Date: Mon, 25 Nov 2024 08:05:40 +0000
Message-ID: <177129.c2497166486@nixpkgs.nixlore.dev>
In-Reply-To: <177129@nixpkgs.nixlore.dev>
References: <177129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/177129#issuecomment-2497166486
X-GitHub-Login: avdv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I just hit this as well, while cross-compiling a static Rust package for `x86_64-w64-mingw32`:
> 
> ```
> /nix/store/gzr1ys4rd4mfrvlx9pl915q3km7asjaf-x86_64-w64-mingw32-binutils-2.43.1/bin/x86_64-w64-mingw32-ld: cannot find -lgcc_eh: No such file or directory
> ```
> 
> Strangely, I did not encounter the same issue for other platforms, only Windows MinGW 64 bit failed.
> 
> @avdv could you explain your work-around?

Basically I did the same as lix: just create an empty static archive called `libgcc_eh.a` and pass it to the `propagatedBuildInputs` / `buildInputs`.

See https://git.lix.systems/lix-project/lix/commit/486d1a143720158e7e17abae151b23bd7575fe01#diff-01eed9ba871e09edf30e72cfb33eb833b447582a
