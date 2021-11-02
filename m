From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] autoPatchhelfHook: call addToDepCache recursive
Date: Tue, 02 Nov 2021 18:48:57 +0000
Message-ID: <144270.c958047438@nixpkgs.nixlore.dev>
In-Reply-To: <144270@nixpkgs.nixlore.dev>
References: <144270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144270#issuecomment-958047438
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ... assuming that we want to use library files only from $out/lib

I think this is the case. at least compilers only look for libs in /lib, not /share
```
$  nix-shell -p zlib nwjs
[nix-shell:/tmp]$ LANG=C gcc -xc /dev/null -lnwjs
/nix/store/5ddb4j8z84p6sjphr0kh6cbq5jd12ncs-binutils-2.35.1/bin/ld: cannot find -lnwjs
collect2: error: ld returned 1 exit status
```
