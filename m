From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `cc-wrapper` does not pass `-stdlib=libc++` as part of `cxxflags`
Date: Fri, 15 Nov 2024 09:54:26 +0000
Message-ID: <191152.c2478421277@nixpkgs.nixlore.dev>
In-Reply-To: <191152@nixpkgs.nixlore.dev>
References: <191152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/191152#issuecomment-2478421277
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We’ve had to disable `-nostdlibinc` on Darwin because it breaks using an `SDKROOT` with `libclang` – effectively an unwrapped compiler – as part of e.g. Rust’s `bindgen`. After discussion with @pwaller, we’ve settled on moving the flag‐injecting patch to the wrapper instead for now, to get a target‐independent Clang build and bring unwrapped compilers close to a vanilla upstream state rather than adding this override at such a low level.

However, I still think that `-nostdlibinc` is the wrong approach for this problem. We try to filter out system dependencies at multiple layers in our toolchains but it’s somewhat flaky at every layer… e.g. `cc-wrapper`’s “purity filter” command‐line parsing hack or this. The only real solution is the sandbox, but of course that doesn’t handle development shells and is not very usable on Darwin. On NixOS there’s no `/usr/include` anyway, and on Darwin it’d only pick up Homebrew‐installed stuff in `/usr/local/include`, which I believe would still require `SDKROOT` to be unusually unset, like using an unwrapped compiler in a strange configuration… basically the only relevant case where all this stuff is buying us something is development shells on non‐NixOS Linux, I think. And those do matter, but… I hope we can find a less blunt implement. Honestly, development shells are kind of weird and leaky already.

Rambling comment, sorry, but I wanted to get my thoughts out. I’m very much in favour of passing `-stdlib` properly and I hope we can drop `-nostdlibinc` on all platforms, one way or another. 

cc @reckenrode who had opinions on this too
