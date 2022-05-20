From: "wyndon" <wyndon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nvidia-open: init at 515.43.04
Date: Fri, 20 May 2022 17:15:02 +0000
Message-ID: <172660.r980449906@nixpkgs.nixlore.dev>
In-Reply-To: <172660@nixpkgs.nixlore.dev>
References: <172660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172660#pullrequestreview-980449906
X-GitHub-Login: wyndon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

So currently, using this driver breaks Lutris, but the issue has already been fixed on `master`. https://github.com/lutris/lutris/issues/4290#issuecomment-1130688592

```sh
❯ lutris
2022-05-20 19:02:11,024: Starting Lutris 0.5.10.1
2022-05-20 19:02:11,046: No folder at /home/wyndon/.local/share/lutris/runners/retroarch/
2022-05-20 19:02:11,070: Using NVIDIA drivers for for Open
2022-05-20 19:02:11,071: GPU: NVIDIA GeForce RTX 2070 SUPER
2022-05-20 19:02:11,071: GPU: 10DE:1E84 1458:4008 (nvidia drivers)
2022-05-20 19:02:11,071: GPU: 8086:3E92 1462:7B45 (i915 drivers)
Traceback (most recent call last):
  File "/nix/store/jpmj8w6kmc4q5m08a97fazzphg33pprj-lutris-original-0.5.10.1/lib/python3.9/site-packages/lutris/gui/application.py", line 409, in do_command_line
    run_all_checks()
  File "/nix/store/jpmj8w6kmc4q5m08a97fazzphg33pprj-lutris-original-0.5.10.1/lib/python3.9/site-packages/lutris/startup.py", line 156, in run_all_checks
    check_driver()
  File "/nix/store/jpmj8w6kmc4q5m08a97fazzphg33pprj-lutris-original-0.5.10.1/lib/python3.9/site-packages/lutris/startup.py", line 81, in check_driver
    if drivers.is_outdated():
  File "/nix/store/jpmj8w6kmc4q5m08a97fazzphg33pprj-lutris-original-0.5.10.1/lib/python3.9/site-packages/lutris/util/graphics/drivers.py", line 112, in is_outdated
    major_version = int(driver_version.split(".")[0])
ValueError: invalid literal for int() with base 10: 'for'
2022-05-20 19:02:11,071: Shutting down Lutris
```

Also, NVENC isn't actually available (https://github.com/NVIDIA/open-gpu-kernel-modules/issues/104). There are probably more quirks, but it shouldn't do any harm to have this in `unstable`. It is usable.

Reviewed-by: wyndon <wyndon@users.noreply.github.com>
