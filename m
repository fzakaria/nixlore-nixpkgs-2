From: "schmittlauch" <schmittlauch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mediatomb/gerbera: Add release note information for 21.03
Date: Fri, 28 May 2021 00:05:52 +0000
Message-ID: <100348.c850019497@nixpkgs.nixlore.dev>
In-Reply-To: <100348@nixpkgs.nixlore.dev>
References: <100348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100348#issuecomment-850019497
X-GitHub-Login: schmittlauch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ardumont Did you see that unfortunately the NixOS tests for mediatomb are failing because of gerbera, while mediatomb still succeeds?

First, the `mkdir` path for the gerbera test is wrong. But even after changing `mediatomb` for `gerbera` in there, the `curl` test fails:
```serverGerbera: must succeed: mkdir -p /var/lib/gerbera/{pictures,audio}
serverGerbera: waiting for the VM to finish booting
serverGerbera: connected to guest root shell
serverGerbera: (connecting took 0.00 seconds)
(0.00 seconds)
(0.02 seconds)
serverGerbera: must succeed: chown -R mediatomb:mediatomb /var/lib/gerbera
(0.03 seconds)
serverGerbera: must succeed: sleep 2
(2.02 seconds)
serverGerbera: waiting for success: systemctl restart mediatomb
serverGerbera # [   27.260642] gerbera[812]: 2021-05-28 00:02:00   info: Gerbera shutting down. Please wait...
serverGerbera # [   27.264609] systemd[1]: Stopping Gerbera media Server...
serverGerbera # [   27.365058] gerbera[812]: 2021-05-28 00:02:00   info: Gerbera exiting. Have a nice day.
serverGerbera # [   27.373946] systemd[1]: mediatomb.service: Succeeded.
serverGerbera # [   27.376390] systemd[1]: Stopped Gerbera media Server.
serverGerbera # [   27.378154] systemd[1]: mediatomb.service: Consumed 240ms CPU time, received 11.6K IP traffic, sent 11.6K IP traffic.
serverGerbera # [   27.387464] systemd[1]: Started Gerbera media Server.
(0.16 seconds)
serverGerbera # [   27.437781] gerbera[918]: 2021-05-28 00:02:00   info: Gerbera UPnP Server 1.8.1 - http://gerbera.io/
serverGerbera # [   27.440490] gerbera[918]: 2021-05-28 00:02:00   info: Copyright 2016-2021 Gerbera Contributors.
serverGerbera # [   27.443417] gerbera[918]: 2021-05-28 00:02:00   info: Gerbera is free software, covered by the GNU General Public License version 2
serverGerbera # [   27.448795] gerbera[918]: 2021-05-28 00:02:00   info: Loading configuration from: /nix/store/j59xhwzg6zysgc90nwi9s8knyrjiqz28-config.xml
serverGerbera # [   27.452741] gerbera[918]: 2021-05-28 00:02:00   info: Checking configuration...
serverGerbera # [   27.455164] gerbera[918]: 2021-05-28 00:02:00   info: Configuration check succeeded.
serverGerbera # [   27.462059] gerbera[918]: 2021-05-28 00:02:00   info: About to migrate metadata from mt_cds_object to mt_metadata
serverGerbera # [   27.464710] gerbera[918]: 2021-05-28 00:02:00   info: No data will be removed from mt_cds_object
serverGerbera # [   27.477374] gerbera[918]: 2021-05-28 00:02:00   info: Migrated metadata - object count: 0
serverGerbera # [   27.486056] gerbera[918]: 2021-05-28 00:02:00   info: Loading 0 configuration items from database
serverGerbera # [   27.493221] gerbera[918]: 2021-05-28 00:02:00   info: Loading autoscan location: /var/lib/gerbera/pictures; recursive: false, last_modified: unset
serverGerbera: must succeed: curl --fail http://serverGerbera:49152/
serverGerbera # [   27.500563] gerbera[918]: 2021-05-28 00:02:00   info: Loading autoscan location: /var/lib/gerbera/audio; recursive: true, last_modified: unset
serverGerbera # [   27.506278] gerbera[918]: 2021-05-28 00:02:01   info: Initialising UPnP with interface: eth1, port: 49152
serverGerbera # [   27.511506] gerbera[918]: 2021-05-28 00:02:01   info: IPv4: Server bound to: 192.168.1.2:49152
serverGerbera # [   27.514627] gerbera[918]: 2021-05-28 00:02:01   info: IPv6: Server bound to: fe80::5054:ff:fe12:102:49152
serverGerbera # [   27.516835] gerbera[918]: 2021-05-28 00:02:01   info: IPv6 ULA/GLA: Server bound to: :49153
serverGerbera # curl: (52) Empty reply from server
serverGerbera: output:
error:
Traceback (most recent call last):
  File "/nix/store/mi8ay9gb6kv346mk3sz4gwj6r2nkvbkl-nixos-test-driver/bin/.nixos-test-driver-wrapped", line 927, in run_tests
    exec(tests, globals())
  File "<string>", line 1, in <module>
  File "<string>", line 23, in <module>
  File "/nix/store/mi8ay9gb6kv346mk3sz4gwj6r2nkvbkl-nixos-test-driver/bin/.nixos-test-driver-wrapped", line 466, in succeed
    raise Exception(
Exception: command `curl --fail http://serverGerbera:49152/` failed (exit code 52)
cleaning up
killing client (pid 10)
killing serverGerbera (pid 21)
(0.00 seconds)
builder for '/nix/store/58cp2gzb9r8b9k7sqrv234zvp862plwr-vm-test-run-mediatomb.drv' failed with exit code 1
error: build of '/nix/store/58cp2gzb9r8b9k7sqrv234zvp862plwr-vm-test-run-mediatomb.drv' failed
```
With gerbera understandibly being the new default, this is pretty bad.
