From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: PCIUtils out of date pci.ids
Date: Sun, 14 Feb 2021 19:30:45 +0000
Message-ID: <112644.c778828457@nixpkgs.nixlore.dev>
In-Reply-To: <112644@nixpkgs.nixlore.dev>
References: <112644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/112644#issuecomment-778828457
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, makes sense.  Except that `pciutils` seems to be in significantly more closures than `hwdata`, so depending on the extra 6+ MB of other data seems significant.  Perhaps make `hwdata` put it into a separate output?  Or `pciutils` could just copy it as a quick work-around (that's free for people with `nix.autoOptimiseStore = true;`)
