From: "nrdxp" <nrdxp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lib.generators.toGitINI hangs on derivations
Date: Sat, 11 Sep 2021 22:22:38 +0000
Message-ID: <137390.c917494113@nixpkgs.nixlore.dev>
In-Reply-To: <137390@nixpkgs.nixlore.dev>
References: <137390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/137390#issuecomment-917494113
X-GitHub-Login: nrdxp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So this worked without error:
```
nix-repl> lib.generators.toGitINI {foo.bar = "${hello}"; }
"[foo]\n\tbar = /nix/store/bhv855cc7a44yz6r5pm4vga9qx66zw91-hello-2.10\n"
```
I was able to reproduce the issue by just passing your example input above though, and in looks like nesting the derivation deeper also still causes the error. I guess we could map over the input at the start of the function and convert any unconverted derivations to strings before moving on. That should allow us to declare store paths _and_ avoid this issue.

Side note:
you shouldn't have to restart your system to recover from the error condition; `kill -9 $proc_id` worked for me
