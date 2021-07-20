From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromium: 91.0.4472.164 -> 92.0.4515.107
Date: Tue, 20 Jul 2021 22:41:07 +0000
Message-ID: <130877.c883752430@nixpkgs.nixlore.dev>
In-Reply-To: <130877@nixpkgs.nixlore.dev>
References: <130877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130877#issuecomment-883752430
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I should be able to take a closer look at this tomorrow but help would be welcome (I have no idea yet how difficult this will be to fix).

The first problem is that there are some GPU regressions in M92 that required `--use-gl=angle --use-angle=swiftshader` to fix the tests (more details in #129738).

The second issue is that since the last M92 update (yesterday) Chromium segfaults in the test (which was already the case for M93). Not sure if this also happens on "real" setups but it seems pretty concerning.
When I tested a M92 release of Google Chrome on a real setup I also had to use `--use-gl=angle --use-angle=swiftshader` (all other `use-gl` and `use-angle` values didn't work properly, IIRC).

Crash output in the VM test:
```
machine: must succeed: su - alice -c 'ulimit -c unlimited; chromium --use-gl=angle --use-angle=swiftshader file:///nix/store/dys158i1w45akkhq4yjch05gvw3j9kvh-chromium-startup.html & disown'
machine # [   12.351448] su[983]: Successful su for alice by root
machine # [   12.357976] su[983]: pam_unix(su:session): session opened for user alice(uid=1000) by (uid=0)
machine # [   12.390091] su[983]: pam_unix(su:session): session closed for user alice
(0.10 seconds)
machine: waiting for startup done to appear on screen
machine: sending monitor command: screendump /build/tmpvaw4web5/ppm
machine # [0720/223818.293620:ERROR:process_memory_range.cc(75)] read out of range
machine # [0720/223818.295061:ERROR:file_io_posix.cc(144)] open /sys/devices/system/cpu/cpu0/cpufreq/scaling_cur_freq: No such file or directory (2)
machine # [0720/223818.296769:ERROR:file_io_posix.cc(144)] open /sys/devices/system/cpu/cpu0/cpufreq/scaling_max_freq: No such file or directory (2)
machine # [   18.399665] systemd[1]: Created slice system-systemd\x2dcoredump.slice.
machine # [   18.416456] systemd[1]: Started Process Core Dump (PID 1011/UID 0).
machine # [   18.848492] systemd-coredump[1012]: Process 985 (chromium) of user 1000 dumped core.
machine # [   18.880699] systemd[1]: systemd-coredump@0-1011-0.service: Succeeded.
```
