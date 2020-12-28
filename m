From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] Bump gcc to gcc10 and binutils to 2.34
Date: Mon, 28 Dec 2020 16:13:15 +0000
Message-ID: <89793.c751768575@nixpkgs.nixlore.dev>
In-Reply-To: <89793@nixpkgs.nixlore.dev>
References: <89793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89793#issuecomment-751768575
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks everyone for working on this!

I noticed two small issues building my system with 4008fd38417:
- `python-prctl` fails on `test_mpx` even with #106875 cherry-picked:
  It looks like mpx support should have been removed in GCC 9.1, so it's strange we're now only seeing this issue with GCC 10: https://www.phoronix.com/scan.php?page=news_item&px=MPX-Removed-From-GCC9
- `ccls` fails to build since `llvmPackages_8.llvm` fails to build:
  [ccls-failure.log](https://github.com/NixOS/nixpkgs/files/5747981/ccls-failure.log)


I noticed that stripping was re-enabled on wine, so I will also confirm if binutils 2.34 fixes the original issue.

**EDIT:** strip with binutils 2.34 now keeps the original DOS stub instead of resetting it, so `Wine builtin DLL` & `Wine placeholder DLL` markers are no longer corrupted!
