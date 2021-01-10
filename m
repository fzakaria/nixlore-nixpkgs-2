From: "viric" <viric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add options for swap discarding (TRIM)
Date: Sun, 10 Jan 2021 23:17:13 +0000
Message-ID: <108948.c757561692@nixpkgs.nixlore.dev>
In-Reply-To: <108948@nixpkgs.nixlore.dev>
References: <108948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108948#issuecomment-757561692
X-GitHub-Login: viric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Isn't this change the same as adding following configuration? (unless `swap` partition is in a different device)
> 
> ```
> fileSystems."swap".options = [ "discard" ];
> boot.initrd.luks.devices."cryptroot".allowDiscards = true;
> ```

Only luksroot had allowDiscards, not the general 'encrypted-devices.nix'. I didn't know I could override options for swap that way either. Does that work? Maybe it should say 'swap0'?

I'm using this change this way:
```
  swapDevices = [ {
       device = "/dev/mapper/swap0";
       discard = true;
       encrypted.enable = true;
       encrypted.blkDev = "/dev/disk/by-id/ata-WDC_WDS120G2G0A-00JH30_1806BB803081-part4";
       encrypted.label = "swap0";
       encrypted.allowDiscards = true;
       } ];
```

> If `TRIM` support is not properly implemented by an SSD vendor, there is a risk of data loss. There should be a
> warning if this PR is merged. Also enabling `TRIM` on an encrypted area is a potential security concern.
> This has been explained here very well: http://asalor.blogspot.com/2011/08/trim-dm-crypt-problems.html.

I agree. I copied the documentation from luksroot.nix
