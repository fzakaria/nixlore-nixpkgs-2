From: "n8henrie" <n8henrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lldb: unable to find support binaries directory on darwin
Date: Fri, 17 Jan 2025 21:42:30 +0000
Message-ID: <252838.c2599263560@nixpkgs.nixlore.dev>
In-Reply-To: <252838@nixpkgs.nixlore.dev>
References: <252838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/252838#issuecomment-2599263560
X-GitHub-Login: n8henrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, working fine here.

Wonder if I configured something somewhere that I've forgotten about?

```console
$ env | grep -i lldb
$
$ cat src/main.rs 
fn a_function() -> u8 {
    println!("hello from a function");
    7
}

fn main() {
    println!("{}", a_function());
    println!("Hello, world!");
}
$ nix run nixpkgs#lldb -- -o 'break set --name foo::a_function' -o 'run' target/debug/foo
(lldb) target create "target/debug/foo"
Current executable set to '/var/folders/kb/tw_lp_xd2_bbv0hqk4m0bvt80000gn/T/tmp.Sls9iz9wTS/foo/target/debug/foo' (arm64).
(lldb) break set --name foo::a_function
Breakpoint 1: where = foo`foo::a_function::h76f9beefe262acae + 20 at main.rs:2:5, address = 0x0000000100000a88
(lldb) run
Process 54001 launched: '/var/folders/kb/tw_lp_xd2_bbv0hqk4m0bvt80000gn/T/tmp.Sls9iz9wTS/foo/target/debug/foo' (arm64)
Process 54001 stopped
* thread #1, name = 'main', queue = 'com.apple.main-thread', stop reason = breakpoint 1.1
    frame #0: 0x0000000100000a88 foo`foo::a_function::h76f9beefe262acae at main.rs:2:5
   1   	fn a_function() -> u8 {
-> 2   	    println!("hello from a function");
   3   	    7
   4   	}
   5   	
   6   	fn main() {
   7   	    println!("{}", a_function());
(lldb) 
```
