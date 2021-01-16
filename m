From: "tmountain" <tmountain@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ubootNanoPCT4: Init at 2021.01
Date: Sat, 16 Jan 2021 18:18:12 +0000
Message-ID: <109423.c761610077@nixpkgs.nixlore.dev>
In-Reply-To: <109423@nixpkgs.nixlore.dev>
References: <109423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109423#issuecomment-761610077
X-GitHub-Login: tmountain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Doing some digging is leading me to wonder if this is related to CPU frequency. [This issue](https://forum.armbian.com/topic/5556-neo2-usually-doesnt-cold-start-on-first-attempt/) showed the same symptom (Getty restarting), and the discussion pointed towards CPU frequency. In previous u-boot builds for the NanoPC-T4, I have seen images incorporated with a specific frequency:

[](url)

```
  # taken from https://github.com/archlinuxarm/PKGBUILDs/pull/1728/files
  tools/mkimage -n rk3399 -T rksd -d ../rkbin/bin/rk33/rk3399_ddr_933MHz_v1.23.bin "${pkgdir}/boot/idbloader.img"
  cat ../rkbin/bin/rk33/rk3399_miniloader_v1.19.bin >> "${pkgdir}/boot/idbloader.img"
```

Not sure if it is related, but throwing out a suggestion in case it is helpful. I'm available to continue testing if needed.
