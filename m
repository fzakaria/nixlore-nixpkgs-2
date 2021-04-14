From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] qutebrowser: 2.1.1 -> 2.2.0
Date: Wed, 14 Apr 2021 12:48:58 +0000
Message-ID: <119376.c819491742@nixpkgs.nixlore.dev>
In-Reply-To: <119376@nixpkgs.nixlore.dev>
References: <119376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119376#issuecomment-819491742
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It says
```
No QtWebEngine .so found in /nix/store/afk7n4smc775fw21nv1dgrk5a199csdq-qtbase-5.15.2/lib
```
That's because the correct path is
```
/nix/store/i54rflnrgibbqjmn09si163i0svvdd98-qtwebengine-5.15.3-a059e74/lib/libQt5WebEngineCore.so
```
`QLibraryInfo.LibrariesPath` just can't work with Nix. I'll add a patch.
