From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add block size to dd command
Date: Fri, 01 Apr 2022 13:58:50 +0000
Message-ID: <166461.c1085937951@nixpkgs.nixlore.dev>
In-Reply-To: <166461@nixpkgs.nixlore.dev>
References: <166461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166461#issuecomment-1085937951
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Did you check the manual on macOS? I guess that's where this is relevant.
> 
> `man dd` on a macOS 12.3 machine says:
> 
> > Where sizes or speed are specified, a decimal, octal, or hexadecimal number of bytes is expected.  If the number ends with a “b”, “k”, “m”, “g”, “t”, “p”, or “w”, the number is multiplied by 512, 1024 (1K), 1048576 (1M), 1073741824 (1G), 1099511627776 (1T), 1125899906842624 (1P) or the number of bytes in an integer, respectively.  Two or more numbers may be separated by an “x” to indicate a product.
> 
> It works with either uppercase or lowercase though, so I can still change it if you'd like.

Ok, then I think only macOS `dd` is flexible on the lower vs upper case. On NixOS (with GNU coreutils):

```
$ dd if=/dev/zero of=/dev/null bs=1m
dd: invalid number: ‘1m’

$ dd if=/dev/zero of=/dev/null bs=1M
^C7896+0 records in
7896+0 records out
8279556096 bytes (8.3 GB, 7.7 GiB) copied, 0.685209 s, 12.1 GB/s
```
