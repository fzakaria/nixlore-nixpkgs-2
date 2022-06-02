From: "mmlb" <mmlb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: CodeQl can not execute java tool
Date: Thu, 02 Jun 2022 18:37:30 +0000
Message-ID: <160981.c1145190080@nixpkgs.nixlore.dev>
In-Reply-To: <160981@nixpkgs.nixlore.dev>
References: <160981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/160981#issuecomment-1145190080
X-GitHub-Login: mmlb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can reproduce and I think the issue has to do with a missing lib:
```
Running build command: [make]
A fatal error occurred: IOException while executing process with args: [/nix/store/21yyw7nrv6k4j1v59z4gjzj4p99rq9ha-codeql-2.8.5/codeql/tools/linux64/preload_tracer, make]
(eventual cause: IOException "error=2, No such file or directory")
Exception: codeql exited with 2
```
```
ldd /nix/store/21yyw7nrv6k4j1v59z4gjzj4p99rq9ha-codeql-2.8.5/codeql/tools/linux64/preload_tracer
	linux-vdso.so.1 (0x00007ffc6d508000)
	libdl.so.2 => /nix/store/lyl6nysc3i3aqhj6shizjgj0ibnf1pvg-glibc-2.34-210/lib/libdl.so.2 (0x00007f822958a000)
	libm.so.6 => /nix/store/lyl6nysc3i3aqhj6shizjgj0ibnf1pvg-glibc-2.34-210/lib/libm.so.6 (0x00007f82294b1000)
	libgcc_s.so.1 => /nix/store/lyl6nysc3i3aqhj6shizjgj0ibnf1pvg-glibc-2.34-210/lib/libgcc_s.so.1 (0x00007f8229497000)
	libpthread.so.0 => /nix/store/lyl6nysc3i3aqhj6shizjgj0ibnf1pvg-glibc-2.34-210/lib/libpthread.so.0 (0x00007f8229492000)
	libc.so.6 => /nix/store/lyl6nysc3i3aqhj6shizjgj0ibnf1pvg-glibc-2.34-210/lib/libc.so.6 (0x00007f8229294000)
	/lib64/ld-linux-x86-64.so.2 => /nix/store/lyl6nysc3i3aqhj6shizjgj0ibnf1pvg-glibc-2.34-210/lib64/ld-linux-x86-64.so.2 (0x00007f8229591000)
```
not sure how to get linux-vdso.so.1 found
