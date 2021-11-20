From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `python3Packages.psutil` is causing segfaults on darwin
Date: Sat, 20 Nov 2021 15:44:56 +0000
Message-ID: <146760.c974668952@nixpkgs.nixlore.dev>
In-Reply-To: <146760@nixpkgs.nixlore.dev>
References: <146760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/146760#issuecomment-974668952
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just tested the x86_64-darwin binaries on my aarch64-darwin system and got the crash.

```
> nix-shell -p python38Packages.psutil --pure --run python --system x86_64-darwin
Python 3.8.11 (default, Sep  2 2021, 11:58:38) 
[Clang 7.1.0 (tags/RELEASE_710/final)] on darwin
Type "help", "copyright", "credits" or "license" for more information.
>>> import psutil
>>> psutil.disk_io_counters()
/private/tmp/nix-shell-27803-0/rc: line 3: 27810 Segmentation fault: 11  python
```
