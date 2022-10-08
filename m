From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd-oomd has failed start conditions on recent nixos-unstable
Date: Sat, 08 Oct 2022 12:43:33 +0000
Message-ID: <195085.c1272310920@nixpkgs.nixlore.dev>
In-Reply-To: <195085@nixpkgs.nixlore.dev>
References: <195085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/195085#issuecomment-1272310920
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Conditions are indeed meant to be skipped silently. The idea of conditions is that you can ship different units for different hosts, and skip them depending on various conditions. I propose opening an issue for the Prometheus exporter.

Oomd gets skipped because your system seems to still be running with cgroupsv1. We could disable all oomd stuff in nixpkgs if we detect non+V2 cgroups, but it's a workaround only for that specific case, and only hiding the Prometheus exporter bug.

On the other hand, I'd strongly recommend switching to cgroupsv2. Support for v1 is getting [removed](https://github.com/systemd/systemd/releases/tag/v252-rc1):

> Please note that we intend to remove cgroupsv1 support from systemd
      release after EOY 2023. If you run services that make explicit use of
      cgroupsv1 features, please implement compatibility with cgroupsv2
      sooner rather than later, if you haven't done so yet. Most of Linux
      userspace has been ported over already.

Is anything setting `systemd.enableUnifiedCgroupHierarchy = false` in the system configuration of whitby (or once was, as it needs a reboot for the kernel cmdline changes to take effect)
