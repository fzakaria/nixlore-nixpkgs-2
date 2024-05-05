From: "n8henrie" <n8henrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lldb: unable to find support binaries directory on darwin
Date: Sun, 05 May 2024 08:51:20 +0000
Message-ID: <252838.c2094691733@nixpkgs.nixlore.dev>
In-Reply-To: <252838@nixpkgs.nixlore.dev>
References: <252838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/252838#issuecomment-2094691733
X-GitHub-Login: n8henrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@reckenrode lldb from your PR seems to work for me, even when I unset `LLDB_DEBUGSERVER_PATH` (my workaround for the prior issues). What wasn't working for you?

```console
$ env | grep '^LL'
$
$ result/bin/lldb -o 'break set --name foo::a_function' -o 'run' target/debug/foo
(lldb) target create "target/debug/foo"
Current executable set to '/var/folders/kb/tw_lp_xd2_bbv0hqk4m0bvt80000gn/T/tmp.XSv1uqijWg/foo/target/debug/foo' (arm64).
(lldb) break set --name foo::a_function
Breakpoint 1: where = foo`foo::a_function::h7a15528ee39ef97c + 20 at main.rs:2:5, address = 0x000000010000088c
(lldb) run
Process 72578 stopped
* thread #1, name = 'main', queue = 'com.apple.main-thread', stop reason = breakpoint 1.1
    frame #0: 0x000000010000088c foo`foo::a_function::h7a15528ee39ef97c at main.rs:2:5
   1    fn a_function() -> u8 {
-> 2        println!("hello from a function");
   3        7
   4    }
   5
   6    fn main() {
   7        a_function();
Process 72578 launched: '/var/folders/kb/tw_lp_xd2_bbv0hqk4m0bvt80000gn/T/tmp.XSv1uqijWg/foo/target/debug/foo' (arm64)
```
