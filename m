From: "futile" <futile@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [20.09] rustup: 1.22.1 -> 1.23.1
Date: Sun, 11 Apr 2021 13:55:42 +0000
Message-ID: <118897.c817311867@nixpkgs.nixlore.dev>
In-Reply-To: <118897@nixpkgs.nixlore.dev>
References: <118897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118897#issuecomment-817311867
X-GitHub-Login: futile
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@risicle It builds on my machine (NixOS), and I don't have access to a mac. Can you debug the issue further on your end? My initial idea would be to build with `RUST_BACKTRACE=1` to see where exactly the build.rs (I think) of sys-info fails, i.e., what causes it to report "no such file or directory". If that doesn't help, maybe `strace` is another option. I just checked the source of `sys-info 0.6.1`, and it's rather small, so maybe you can also try just building that on your own to find what's going wrong (my idea to do so: create an empty project with `sys-info = "0.6.1."` as a dependency and run `cargo build`, then the source will be in `~/.cargo/registry/src/github.com-<some-hash>/sys-info-0.6.1`).
