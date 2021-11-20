From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `python3Packages.psutil` is causing segfaults on darwin
Date: Sat, 20 Nov 2021 15:42:28 +0000
Message-ID: <146760.c974668487@nixpkgs.nixlore.dev>
In-Reply-To: <146760@nixpkgs.nixlore.dev>
References: <146760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/146760#issuecomment-974668487
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry, yeah. I also tested that first but only posted the second results. Here’s what I get with the first snippet.

```
$ nix-shell -p python38Packages.psutil --pure --run python
Python 3.8.11 (default, Sep  2 2021, 11:54:43) 
[Clang 11.1.0 ] on darwin
Type "help", "copyright", "credits" or "license" for more information.
>>> import psutil
>>> psutil.disk_io_counters()
sdiskio(read_count=35966804, write_count=8307065, read_bytes=2622787362816, write_bytes=146699354112, read_time=9528325, write_time=641991)
>>> psutil.sensors_battery()
sbattery(percent=90, secsleft=34680, power_plugged=False)
>>> 
```
