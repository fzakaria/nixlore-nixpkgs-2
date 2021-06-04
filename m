From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ubootRockPro64: Fix boot hanging
Date: Fri, 04 Jun 2021 21:22:04 +0000
Message-ID: <125730.c855004501@nixpkgs.nixlore.dev>
In-Reply-To: <125730@nixpkgs.nixlore.dev>
References: <125730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125730#issuecomment-855004501
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alright, it was unfair of me to say it was running fine since I'm using [Tow-Boot](https://tow-boot.org/) rather than U-Boot, for which I've included the following change:

 - https://patchwork.ozlabs.org/project/uboot/patch/20210406151059.1187379-1-icenowy@aosc.io/

I don't think I realized it fixed that issue, if it does indeed.

Try adding the following patch:

```nix
# https://patchwork.ozlabs.org/project/uboot/list/?series=237654&archive=both&state=*
(fetchpatch {
  url = "https://patchwork.ozlabs.org/series/237654/mbox/";
  sha256 = "0aiw9zk8w4msd3v8nndhkspjify0yq6a5f0zdy6mhzs0ilq896c3";
})
```

This would be a better workaround imo. Though this change itself won't be accepted by upstream as-is, and the author is working on a fixed version (readling the thread).

Though what's odd is that I have the ROC-RK3399-PC running fine without that patch. I applied this particular patch only for the Pinebook Pro.
