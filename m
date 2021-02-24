From: "SCOTT-HAMILTON" <SCOTT-HAMILTON@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Perl fails to cross-compile from macOS
Date: Wed, 24 Feb 2021 11:49:52 +0000
Message-ID: <113985.c785021882@nixpkgs.nixlore.dev>
In-Reply-To: <113985@nixpkgs.nixlore.dev>
References: <113985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/113985#issuecomment-785021882
X-GitHub-Login: SCOTT-HAMILTON
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Running the patch manually gives me this output on nixos :
```
patching file Configure
Hunk #1 succeeded at 108 (offset 2 lines).
Hunk #2 succeeded at 1427 with fuzz 1 (offset 98 lines).
Hunk #3 succeeded at 1441 with fuzz 1 (offset 101 lines).
Hunk #4 succeeded at 1481 with fuzz 1 (offset 104 lines).
Hunk #5 succeeded at 2537 (offset 107 lines).
Hunk #6 succeeded at 5032 (offset 113 lines).
Hunk #7 succeeded at 8860 (offset 277 lines).
Hunk #8 succeeded at 21005 (offset 1127 lines).
patching file ext/Errno/Errno_pm.PL
patching file hints/freebsd.sh
Hunk #1 succeeded at 127 (offset 8 lines).
patching file hints/linux.sh
```
The 2 lines offset didn't seem to be considered on your build.

I've cleaned the patch to have no more confusions, could you try this fix here : https://gist.github.com/SCOTT-HAMILTON/7a606041b497a379191cf77ca84c95d4.

One liner (to run in nixpkgs root dir): 
```sh
curl https://gist.githubusercontent.com/SCOTT-HAMILTON/7a606041b497a379191cf77ca84c95d4/raw/acefe422ba1874e33521c77540008771f8efedd9/macos-cross-rpi-perl-patch-fix.patch | patch -p1
```
