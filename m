From: "matrss" <matrss@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yash: 2.53 -> 2.54
Date: Fri, 19 May 2023 13:14:07 +0000
Message-ID: <218264.r1434402054@nixpkgs.nixlore.dev>
In-Reply-To: <218264@nixpkgs.nixlore.dev>
References: <218264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218264#pullrequestreview-1434402054
X-GitHub-Login: matrss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

##### Reviewed points

- [x] package name fits guidelines
- [x] package version fits guidelines
- [x] package build on x86_64-linux
- [x] executables tested on x86_64-linux
- [ ] all depending packages build

##### Possible improvements

##### Comments
I have to retract my previous comment, it looks like this yash version indeed introduces a change that breaks getoptions test suite. I previously assumed that the issue was the failing shellcheck addressed in #230869.

Specifically it looks like this change is the issue here (from yash's changelog):
```
  =  The shell now requires a corresponding external executable to
     exist in $PATH when running a built-in that works like a standard
     external utility even when the POSIXly-correct mode is inactive.
     Such built-ins are now categorized as "substitutive" built-ins.
```

shellspec in getoptions' test suite complains about missing `[` and `echo` commands in yash.
The weird thing is that `[` and `echo` are actually available in the PATH of the check phase and should therefore be available as built-ins from yash. I am not sure how to fix this issue.

Edit: filed an issue with shellspec, since I think the problem lies there: https://github.com/shellspec/shellspec/issues/299
