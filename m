From: "hrhino" <hrhino@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/49] Generate tiny compiled binary for wrapping executables
Date: Sun, 22 Aug 2021 16:38:00 +0000
Message-ID: <124556.c903295829@nixpkgs.nixlore.dev>
In-Reply-To: <124556@nixpkgs.nixlore.dev>
References: <124556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124556#issuecomment-903295829
X-GitHub-Login: hrhino
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I love this! It took a moment of fiddling about but I used the default `makeWrapper`, this PR's `makeBinaryWrapper`, and `makeBinaryWrapper` from #95569, and got this:
```
-r-xr-xr-x 1 root root  80128 Dec 31  1969 binary-nim
-r-xr-xr-x 1 root root    291 Dec 31  1969 current
-rwxr-xr-x 1 haro users 14232 Dec 31  1969 binary-c
```
so while this is significantly heavier than the shell-script version (unsurprisingly &mdash; the debug string literal is going to be around the size of the script) it's _significantly_ smaller than the one that depends on `nim` and its json libraries and such, so I think it's seriously worth considering this over that (the operation of this executable is also more straightforward IMO).

On the other hand, that one has much more features. Looking at the current uses of `makeWrapper`, I think you'll have to add `--add-flags`, `--prefix`, and `--suffix` at least to support most use cases.
