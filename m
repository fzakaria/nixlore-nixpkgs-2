From: "bergkvist" <bergkvist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: makeBinaryWrapper: Variable expansion at runtime
Date: Wed, 11 May 2022 18:29:03 +0000
Message-ID: <172583.c1124156326@nixpkgs.nixlore.dev>
In-Reply-To: <172583@nixpkgs.nixlore.dev>
References: <172583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/172583#issuecomment-1124156326
X-GitHub-Login: bergkvist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just tested this on macOS (x86 Big Sur), and it does not behave the same way/give the same output:
```c
// ...
putenv("expandme=xyz");
const char *str = "$0 '$noexpansion with spaces' $@ -after $expandme";
// ...
```

```
./main -a -b -c

p.offset = 140701795755056
p.we_wordc = 4
p.we_wordv[0] = "sh"
p.we_wordv[1] = "$noexpansion with spaces"
p.we_wordv[2] = "-after"
p.we_wordv[3] = "xyz"
```

This is likely a consequence of this quote from the documentation:
> https://man7.org/linux/man-pages/man3/wordexp.3.html
> The result of expansion of special parameters ($@, $*, $#, $?, $-, $$, $!, $0) is unspecified.

So we should probably disallow usage of these since they are not portable.
