From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ungoogled-chromium,chromium+llvm: use versionhistory.googleapis.com over omahaproxy.appspot.com, fix various update script issues
Date: Thu, 13 Apr 2023 08:36:49 +0000
Message-ID: <225281.r1382922192@nixpkgs.nixlore.dev>
In-Reply-To: <225281@nixpkgs.nixlore.dev>
References: <225281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225281#pullrequestreview-1382922192
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The llvm scirpt works as expected and looks good to me, also didn't find any other references to history that weren't edited to releases.

But the chromium scirpt has a problems for me:
For downloading with prefatch-nix it creates a tmpfs which is not large-enough for the file it want's to download and causes the download to crash, because it thinks there is not enough space left.

output of df -h:
```
tmpfs           1,6G  1,6G     0 100% /run/user/1000
```

Error message:
```
error: writing to file: No space left on device
```
It then restarts the download which crashes with the same error and just ends up looping


In another PR someone should fix the deprecation warning: 
```
~/Projects/nixos/nixpkgs/./pkgs/applications/networking/browsers/chromium/update.py:18: DeprecationWarning: The distutils package is deprecated and slated for removal in Python 3.12. Use setuptools or check PEP 632 for potential alternatives
```
