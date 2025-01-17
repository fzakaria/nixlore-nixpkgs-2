From: "antoineco" <antoineco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lldb: unable to find support binaries directory on darwin
Date: Fri, 17 Jan 2025 11:36:42 +0000
Message-ID: <252838.c2598171564@nixpkgs.nixlore.dev>
In-Reply-To: <252838@nixpkgs.nixlore.dev>
References: <252838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/252838#issuecomment-2598171564
X-GitHub-Login: antoineco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@n8henrie sorry for hijacking an old issue. In https://github.com/NixOS/nixpkgs/issues/252838#issuecomment-2094691733 you claimed that `rust-lldb` was now usable for you without setting `LLDB_DEBUGSERVER_PATH`. I was unable to verify that on the current nixpkgs `master`:

```console
$ /nix/store/301m432ckbfx8k8gdrqqsgzyk6paz6vq-lldb-19.1.5/bin/lldb -o 'break set --name myproject::main' -o 'run' target/debug/myproject
(lldb) target create "target/debug/myproject"
Current executable set to '/myproject/target/debug/myproject' (arm64).
(lldb) break set --name myproject::main
Breakpoint 1: where = myproject`myproject::main::he863cced47d5bd93 + 20 at main.rs:8:9, address = 0x00000001000066ec
(lldb) run
error: unable to locate debugserver
(lldb)
```

This can be solved by exporting `LLDB_DEBUGSERVER_PATH` on my side:
```sh
export LLDB_DEBUGSERVER_PATH=/Applications/Xcode.app/Contents/SharedFrameworks/LLDB.framework/Versions/A/Resources/debugserver
```

However, I was under the impression that #325525 has addressed that issue already?
