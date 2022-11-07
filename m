From: "pshirshov" <pshirshov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] prometheus-smartctl-exporter: unstable-2020-11-14 -> 0.9.0
Date: Mon, 07 Nov 2022 22:16:01 +0000
Message-ID: <199773.c1306299624@nixpkgs.nixlore.dev>
In-Reply-To: <199773@nixpkgs.nixlore.dev>
References: <199773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199773#issuecomment-1306299624
X-GitHub-Login: pshirshov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This snippet may/should fix your issue:

```
  services.prometheus.exporters = {
    smartctl = {
      group = "disk";
    };
  };

  services.udev.extraRules = ''
    SUBSYSTEM=="nvme", GROUP="disk"
    SUBSYSTEM=="block", GROUP="disk"
  '';
```

If it does the problem is not relevant to/caused by the version update (I think).

The commandline seems to be parsed properly so that's either an upstream bug or an issue with the formula. I wasn't able to get both versions running with dynamic uids and had to explicitly run the exporter under disk group.

Anyway, I'm going to maintain the formula in my private repo and let someone else deal with this.
