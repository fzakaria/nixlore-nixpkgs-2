From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Easyeffects crashes when Echo Canceller is used
Date: Fri, 02 Sep 2022 16:37:19 +0000
Message-ID: <189481.c1235704905@nixpkgs.nixlore.dev>
In-Reply-To: <189481@nixpkgs.nixlore.dev>
References: <189481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/189481#issuecomment-1235704905
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can reproduce it but it is not a regular crash – there is not core dump. It appears to be killed.

Weirdly when I run it with:

```
$ gdb easyeffects
[…]
(gdb) catch signal SIGKILL
Catchpoint 1 (signal SIGKILL)
(gdb) catch syscall kill 
Catchpoint 2 (syscall 'kill' [62])
(gdb) run
[…]
Program terminated with signal SIGKILL, Killed.
The program no longer exists.
```

The termination is not caught.
