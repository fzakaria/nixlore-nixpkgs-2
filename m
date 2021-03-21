From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] inspircd: init at 3.9.0
Date: Sun, 21 Mar 2021 11:12:36 +0000
Message-ID: <117073.c803556808@nixpkgs.nixlore.dev>
In-Reply-To: <117073@nixpkgs.nixlore.dev>
References: <117073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117073#issuecomment-803556808
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The resulting build has a `lib/` with the API as .sos, we should split that into a different output.

Ah no, the `lib/` contains the core modules.

So now with the minimal config, I get

```
> strace -fe trace=file ~/nixpkgs/result/bin/inspircd --config ./conf
…
InspIRCd - Internet Relay Chat Daemon
See /INFO for contributors & authors

stat("/home/philip/nixpkgs/tmp/irc/conf", {st_mode=S_IFREG|0644, st_size=72, ...}) = 0
access("/home/philip/nixpkgs/tmp/irc/conf", F_OK) = 0
strace: Process 24967 attached
InspIRCd Process ID: 24967
[pid 24967] openat(AT_FDCWD, "/home/philip/nixpkgs/tmp/irc/conf", O_RDONLY) = 4
[pid 24967] openat(AT_FDCWD, "./pidfile", O_WRONLY|O_CREAT|O_TRUNC, 0666) = 4

Loading core modules [pid 24967] openat(AT_FDCWD, "/nix/store/c7phjasbrr2g7p55w0ad5yyd0cmrj9sz-inspircd-3.9.0/usr/lib/inspircd", O_RDONLY|O_NONBLOCK|O_CLOEXEC|O_DIRECTORY) = -1 ENOENT (No such file or directory)
failed!
[pid 24967] unlink("./client-socket")   = 0
[pid 24967] +++ exited with 9 +++
+++ exited with 0 +++
```

It tries to load them from `/usr/lib/inspircd` instead of `/lib/inspircd`!
