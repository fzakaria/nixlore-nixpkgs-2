From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/networkd: fix wait-online on networking.useDHCP default configuration
Date: Sun, 01 Oct 2023 23:17:11 +0000
Message-ID: <258345.r1651976723@nixpkgs.nixlore.dev>
In-Reply-To: <258345@nixpkgs.nixlore.dev>
References: <258345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258345#pullrequestreview-1651976723
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm a little confused here, so I'll sum up what I mentioned in the comments that confused me. When using `newtorking.useDHCP`, the problem was that we didn't want it to block waiting for *every* generically named interface that matches our `genericDhcpNetworks`, as it's quite common for a device to have many generic interfaces with only one plugged in. Previously, we used `RequiredForOnline = false;` so that `systemd-networkd-wait-online` wouldn't have to wait for all those interfaces. This was wrong because it caused `systemd-networkd-wait-online` to do nothing useful whatsoever.

The new behavior in 254 is no longer allowing us to make that mistake. The systemd folks suggested that the behavior we actually want is the behavior of `--any`, not the old `RequiredForOnline=no` behavior. This way `systemd-networkd-wait-online` does actually wait for at least one interface to be configured, which is useful. But it *doesn't* require *all* of them to be configured, eliminating the need for the `RequiredForOnline` trick we used before that no longer works. And importantly, we only want any of this in the first place if we have `networking.useDHCP`; we don't want it when the user has explicit network configuration instead of `networking.useDHCP` because that indicates that they do actually want all those interfaces to become configured.

So we should remove the `RequiredForOnline` trick, and we should set `anyInterface` so that it's enabled by default only if `networking.useDHCP` is enabled; otherwise enabling `anyInterface` is *not* a correct default, as explicit network configuration is in effect, so proper waiting is desired.

Does that sound like the behavior we want?
