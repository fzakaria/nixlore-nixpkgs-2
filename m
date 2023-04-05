From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.jaxlib-build: share fetch derivation between different build derivations
Date: Wed, 05 Apr 2023 13:19:22 +0000
Message-ID: <221390.c1497474694@nixpkgs.nixlore.dev>
In-Reply-To: <221390@nixpkgs.nixlore.dev>
References: <221390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221390#issuecomment-1497474694
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Got it down to one last issue:

On darwin:
```
$ ln -s broken broken
$ ls -l broken
lrwxr-xr-x@ 1 uri  staff  6  5 Apr 23:11 broken@ -> broken
```

On linux:
```
$ ln -s broken broken
$ ls -l broken
lrwxrwxrwx 1 uri uri 6 Apr  5 13:11 broken -> broken
```

Ignore the different group and slightly different display of `ls`, the key difference is the mode is different, and that mode is what is stored in the archive. Luckily the solution is quite simple: on linux the mode of symlinks cannot be changed, but on darwin it can, so if we can make the mode the same on darwin it should all be good.
