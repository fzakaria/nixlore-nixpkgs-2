From: "roedals" <roedals@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mold: init at 0.9.2
Date: Tue, 27 Jul 2021 18:30:38 +0000
Message-ID: <128889.c887736966@nixpkgs.nixlore.dev>
In-Reply-To: <128889@nixpkgs.nixlore.dev>
References: <128889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128889#issuecomment-887736966
X-GitHub-Login: roedals
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I noticed that `mold --run` works, but isn't "effective", on NixOS. `mold --run` works by LD_PRELOADing a library that intercepts certain functions (`execlp`, `execvpe`, `execvp`, `execv`, `posix_spawn`, `execle`, `execve`, and `execl`) and checking if you're trying to launch `/usr/bin/ld{,.lld,.gold}`, and if you are, launches mold instead. However, `/usr/bin` isn't in path on NixOS by default. It works better if you add a directory containing symlinks to `bin/mold` to PATH when launching `mold`, but even then I couldn't get cargo or gcc to use mold.

Some notes (because GitHub still doesn't support footnotes):
- A list of intercepted functions can be generated using `readelf -s result/lib/mold/mold-wrapper.so`.
- `mold --run` is the recommended way to use Mold with Cargo, which is why this matters.
- The source code of mold-wrapper.so is [here](https://github.com/rui314/mold/blob/main/mold-wrapper.c), and the source code of `mold --run` is [here](https://github.com/rui314/mold/blob/main/subprocess.cc#L276-L303)
