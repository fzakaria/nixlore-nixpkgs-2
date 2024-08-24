From: "IslandUsurper" <IslandUsurper@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] erlang: cross compile support
Date: Sat, 24 Aug 2024 23:12:41 +0000
Message-ID: <222407.c2308569005@nixpkgs.nixlore.dev>
In-Reply-To: <222407@nixpkgs.nixlore.dev>
References: <222407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222407#issuecomment-2308569005
X-GitHub-Login: IslandUsurper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
❯ nix build .#pkgsCross.aarch64-multiplatform.beam_nox.packages.erlang_26.ex_doc
error: builder for '/nix/store/gi6ddzqqnjdl7xx08rr3vw14c9fg0x7c-ex_doc-aarch64-unknown-linux-gnu-0.34.1.drv' failed with exit code 127;
       last 10 log lines:
       > Running phase: fixupPhase
       > shrinking RPATHs of ELF executables and libraries in /nix/store/h2yk4pyqsxj7gqn25icy9w8wcqsjvk35-ex_doc-aarch64-unknown-linux-gnu-0.34.1
       > checking for references to /build/ in /nix/store/h2yk4pyqsxj7gqn25icy9w8wcqsjvk35-ex_doc-aarch64-unknown-linux-gnu-0.34.1...
       > patching script interpreter paths in /nix/store/h2yk4pyqsxj7gqn25icy9w8wcqsjvk35-ex_doc-aarch64-unknown-linux-gnu-0.34.1
       > stripping (with command aarch64-unknown-linux-gnu-strip and flags -S -p) in  /nix/store/h2yk4pyqsxj7gqn25icy9w8wcqsjvk35-ex_doc-aarch64-unknown-linux-gnu-0.34.1/bin
       > removing files for Microsoft Windows
       > wrapping programs in /nix/store/h2yk4pyqsxj7gqn25icy9w8wcqsjvk35-ex_doc-aarch64-unknown-linux-gnu-0.34.1/bin with their runtime deps
       > /nix/store/5vnac2x480gx7abw7kb7w5dk0kxj0a6r-erlang-26.2.5.1-aarch64-unknown-linux-gnu/lib/erlang/bin/../erts-14.2.5.1/bin/dyn_erl: line 1: ELF��@@@8: not found
       > /nix/store/5vnac2x480gx7abw7kb7w5dk0kxj0a6r-erlang-26.2.5.1-aarch64-unknown-linux-gnu/lib/erlang/bin/../erts-14.2.5.1/bin/dyn_erl: line 3: syntax error: unexpected ")"
       > /nix/store/5vnac2x480gx7abw7kb7w5dk0kxj0a6r-erlang-26.2.5.1-aarch64-unknown-linux-gnu/lib/erlang/bin/.erl-wrapped: exec: line 57: ./erts-14.2.5.1/bin/erlexec: not found
       For full logs, run 'nix log /nix/store/gi6ddzqqnjdl7xx08rr3vw14c9fg0x7c-ex_doc-aarch64-unknown-linux-gnu-0.34.1.drv'.
```
Hm. `dyn_erl` seems to have the right header, but that `)` does look odd. I don't know enough about ELF, to really know why it's breaking.
