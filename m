From: "tpwrules" <tpwrules@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Qt/KDE applications segfault on start due to stale qmlcache
Date: Thu, 20 Oct 2022 22:55:47 +0000
Message-ID: <177720.c1286249264@nixpkgs.nixlore.dev>
In-Reply-To: <177720@nixpkgs.nixlore.dev>
References: <177720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/177720#issuecomment-1286249264
X-GitHub-Login: tpwrules
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did some lightly scientific benchmarking to see how much the QML cache really mattered. My test system is an ODROID-C4 with a 64GB Sandisk Extreme memory card as storage and an older commit of NixOS 22.05. Not bottom of the barrel, but pretty low end as far as systems on which it is reasonable to run a full-fat desktop environment. Note also that this is not a daily driver system so there aren't loads of services running or applications installed (though it's not deliberately stripped down).

I first tried cool-retro-term as I found it on GitHub as using a lot of QML. It ends up with about 388K of QML cache across 29 files. I ran each command below to simply list some files and exit immediately, ignoring times where the GUI actually visibly started. Each command was run three times and real time recorded.

* disk cache enabled: `time cool-retro-term -e ls`: 2.147s, 2.172s, 2.143s
* disk cache disabled: `time QML_DISABLE_DISK_CACHE=1 cool-retro-term -e ls`: 2.428s, 2.411s, 2.426s
* disk cache enabled but deleted `rm -rf ~/.cache/cool-retro-term/qmlcache && time cool-retro-term -e ls`: 2.598s, 2.581s, 2.575s

It seems that disabling the disk cache imposes a launch penalty of about 10%. However, having the disk cache enabled but deleting the files imposes an additional penalty of 7-8%, presumably due to the time required to search for the cache files and write them back out. I don't imagine the CPU work would change significantly here.

I then wanted to try Plasma as it is a bigger program (3.5M of QML cache in 220 files) and one thing upstream Qt specifically mentioned they targeted with the cache is disk thrashing during startup. So I set up my system to auto log in to Plasma and added `environment.sessionVariables = { QML_DISABLE_DISK_CACHE = "1"; };` to my configuration to globally disable the disk cache for all programs. I then used a stopwatch to time how long it took from when I hit the enter key to select the system generation in Tow-Boot to when my desktop icons appeared. I ran each trial three times.

* disk cache enabled: 66s, 65s, 65s
* disk cache disabled (as above): 66s, 66s, 66s
* disk cache enabled but deleted: 70s, 70s, 69s

It looks here like the QML cache helps less as my system is disk-limited during boot. But here the additional time required to check for and fail to find cached files is measurable. So adding a system service to delete the files is not a great option, and adding an additional step to read in and hash the source may cause slowdowns too.

Based on this data, it seems quite reasonable to patch the disk cache out of Qt. This would finally stop mysterious crashes and glitches in Qt applications and only slightly slow down application launches, and not slow down boot at all. These effects will likely be less noticeable too on more powerful systems. I will propose a patch for this shortly and hope we can get it in in time for 22.11.

EDIT: benchmarks for launching `cool-retro-term` on my Xeon E-2176M laptop w/ NVMe SSD:
* disk cache enabled: 0.344s, 0.332s, 0.328s
* disk cache disabled: 0.376s, 0.357s, 0.358s
* disk cache enabled but deleted: 0.583s, 0.527s, 0.547s

So somewhat more variance but the same overall result as the slower system when disabling the cache. But the overall effect to the user is an order of magnitude less. However it seems the disk activity involved in regenerating the cache doubles the launch time, even on a nice modern fast disk.
