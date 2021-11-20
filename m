From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `python3Packages.psutil` is causing segfaults on darwin
Date: Sat, 20 Nov 2021 13:57:33 +0000
Message-ID: <146760.c974653993@nixpkgs.nixlore.dev>
In-Reply-To: <146760@nixpkgs.nixlore.dev>
References: <146760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/146760#issuecomment-974653993
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can’t reproduce on aarch64-darwin running macOS 12.0.1. I tried both the aarch64 and x86_64 builds of Python. (Not saying this isn’t a problem, but it may be that it’s dependent on the macOS version being run.)

```
reckenrode@dyrstelice ~/D/python-testing> nix shell nixpkgs#python38 
Welcome to fish, the friendly interactive shell
Type help for instructions on how to use fish
reckenrode@dyrstelice ~/D/python-testing> python -m venv venv
reckenrode@dyrstelice ~/D/python-testing> source venv/bin/activate.fish 
(venv) reckenrode@dyrstelice ~/D/python-testing> pip install psutil
Collecting psutil
  Downloading psutil-5.8.0.tar.gz (470 kB)
     |████████████████████████████████| 470 kB 3.0 MB/s 
Using legacy 'setup.py install' for psutil, since package 'wheel' is not installed.
Installing collected packages: psutil
    Running setup.py install for psutil ... done
Successfully installed psutil-5.8.0
WARNING: You are using pip version 21.1.1; however, version 21.3.1 is available.
You should consider upgrading via the '/Users/reckenrode/Developer/python-testing/venv/bin/python -m pip install --upgrade pip' command.
(venv) reckenrode@dyrstelice ~/D/python-testing> python
Python 3.8.11 (default, Sep  2 2021, 11:54:43) 
[Clang 11.1.0 ] on darwin
Type "help", "copyright", "credits" or "license" for more information.
>>> import psutil
>>> psutil.disk_io_counters()
sdiskio(read_count=35615807, write_count=8211080, read_bytes=2618724024320, write_bytes=144779620352, read_time=9463055, write_time=634505)
>>> psutil.sensors_battery()
sbattery(percent=100, secsleft=26820, power_plugged=False)
>>> 
```
