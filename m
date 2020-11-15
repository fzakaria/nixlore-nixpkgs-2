From: "mcncm" <mcncm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Idris2: repl fails to start
Date: Sun, 15 Nov 2020 00:24:55 +0000
Message-ID: <103557.c727286002@nixpkgs.nixlore.dev>
In-Reply-To: <103557@nixpkgs.nixlore.dev>
References: <103557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/103557#issuecomment-727286002
X-GitHub-Login: mcncm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Agh, I have to say, you're really good at remote-troubleshooting. Ok, here's what happened. It's totally my fault: I previously had a different OS installed, and at some point decided to try out Idris 2. In order not to pollute my /usr/bin, I manually built it somewhere under my homedir on my PATH. Later, I installed NixOS, copied over my home directory, and... Anyway, I should have realized immediately, but didn't.

```
openat(AT_FDCWD, "/home/mcncm/.local/lib/libidris2_support.so", O_RDONLY|O_CLOEXEC) = 3
```

Thanks so much for helping to get to bottom of this. I appreciate it. (And I'll be sure to put strace in my regular rotation in the future!)
