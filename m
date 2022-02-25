From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/tests: fix switchTest
Date: Fri, 25 Feb 2022 19:09:28 +0000
Message-ID: <161859.c1051120404@nixpkgs.nixlore.dev>
In-Reply-To: <161859@nixpkgs.nixlore.dev>
References: <161859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161859#issuecomment-1051120404
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, I'm still getting another problem even with this PR:
```
machine # [   55.922029] nixos[2645]: finished switching to system configuration /nix/store/ach2gr8ss9mxvkjy050qm7q77iqm53a3-nixos-system-machine-22.05.git.35ea9035c1d
(finished: must succeed: /nix/store/nd0g7xz7hwpl011s7kjzx69r1hym6hs4-nixos-system-machine-22.05.git.35ea9035c1d/specialisation/unitWithBackslashModified/bin/switch-to-configuration test 2>&1, in 4.32 seconds)
The haystack that will cause the following exception is:
---
stopping the following units: escaped\x2ddash.service
activating the configuration...
setting up /etc...
setting up tmpfiles
starting the following units: escaped\x2ddash.service
the following new units were started: logrotate.service
---
Test "services" failed with error: "Unexpected string 'the following new units were started:' was found"
cleanup
kill machine (pid 9)
machine # qemu-kvm: terminating on signal 15 from pid 6 (/nix/store/afi0ysqw20yiiw2gr2d28dx40bc4ddf8-python3-3.9.10/bin/python3.9)
(finished: cleanup, in 0.03 seconds)
kill vlan (pid 7)
kill vlan (pid 8)
```

EDIT: maybe it's just something on my side (even though repeated), as I see OfBorg succeeding and you also surely tested this.
