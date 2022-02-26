From: "dhess" <dhess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] modprobe: install systemd's modprobe options
Date: Sat, 26 Feb 2022 15:17:50 +0000
Message-ID: <161391.c1052190023@nixpkgs.nixlore.dev>
In-Reply-To: <161391@nixpkgs.nixlore.dev>
References: <161391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161391#issuecomment-1052190023
X-GitHub-Login: dhess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This commit appears to have broken a legitimate networking use case, as far as I can tell. 

I have a simple virtual IP NixOS module, which I've been using for years, that uses the dummy interface:

https://github.com/hackworthltd/hacknix/blob/14c851dfaa1b91b1ddc28d98a4d34d697f87a05a/nix/modules/networking/virtual-ips/default.nix

This module has a correspondingly simple test:

https://github.com/hackworthltd/hacknix/blob/14c851dfaa1b91b1ddc28d98a4d34d697f87a05a/tests/fixtures/virtual-ips.nix

I updated my nixpkgs pin to 9222ae36b208d1c6b55d88e10aa68f969b5b5244, and now this test hangs/times out.

I also have several other tests in that repo that use the dummy interface for a similar purpose, and those all fail as well. It appears the interface bring-up is timing out:

```
server2 # [  302.735669] systemd[1]: sys-subsystem-net-devices-dummy0.device: Job sys-subsystem-net-devices-dummy0.device/start timed out.
server2 # [  302.736668] systemd[1]: Timed out waiting for device /sys/subsystem/net/devices/dummy0.
server2 # [  302.737380] systemd[1]: Dependency failed for Address configuration of dummy0.
server2 # [  302.738003] systemd[1]: network-addresses-dummy0.service: Job network-addresses-dummy0.service/start failed with result 'dependency'.
server2 # [  302.740297] systemd[1]: sys-subsystem-net-devices-dummy0.device: Job sys-subsystem-net-devices-dummy0.device/start failed with result 'timeout'.
```

I've confirmed that c2147ab6a88 is the culprit via `git bisect`.

I tried removing the `boot.kernelModules = [ "dummy" ];` config, and I've tried renaming the interface to `dummy1`, but the tests still time out. I even tried switching from `dummy0` to `macvlans.vif0` as the interface on which to run the virtual IPs, and the tests still fail, which is disturbing.
