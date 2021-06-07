From: "wizeman" <wizeman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keepassxc: build in release mode instead of debug mode
Date: Mon, 07 Jun 2021 19:25:44 +0000
Message-ID: <125505.c856197099@nixpkgs.nixlore.dev>
In-Reply-To: <125505@nixpkgs.nixlore.dev>
References: <125505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125505#issuecomment-856197099
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm guessing the failure is probably non-deterministic. I run into non-deterministic build failures all the time because I'm building with higher concurrency and parallelism by default: the machine has 32 cores / 64 hyperthreads, all packages build with up to -j32 and up to 16 packages are being compiled or tested at any point in time.

For example, just about an hour ago I ran into this one, which is a non-deterministic build failure due to a timing-sensitive test (which I also run into all the time): https://github.com/gabime/spdlog/issues/1967

Another common type of non-deterministic build failure that I run into all the time is when compiling file A depends on a build-time generated file B, but file B is missing because A gets built before B due to a race condition in the build system... 

These are usually hard to catch unless the build machine has high parallelism and is highly loaded (like mine is).
