From: "bergkvist" <bergkvist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: makeBinaryWrapper: Variable expansion at runtime
Date: Wed, 11 May 2022 20:44:17 +0000
Message-ID: <172583.c1124278107@nixpkgs.nixlore.dev>
In-Reply-To: <172583@nixpkgs.nixlore.dev>
References: <172583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/172583#issuecomment-1124278107
X-GitHub-Login: bergkvist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems to work on macOS (x86) with `${:+`:
```c
// ...
putenv("y=Hello");
const char *str = "${x:+$y} world";
// ...
```

```
gcc main.c -o main && ./main
p.offset = 140702032323664
p.we_wordc = 1
p.we_wordv[0] = "world"

gcc main.c -o main && x=1 ./main
p.offset = 140701805683792
p.we_wordc = 2
p.we_wordv[0] = "Hello"
p.we_wordv[1] = "world"
```

Not sure what the offset is for - but it seems to generally be 0 on Linux, and some huge number on macOS.
