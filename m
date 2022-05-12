From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xow: install firmware manually
Date: Thu, 12 May 2022 22:43:03 +0000
Message-ID: <172774.c1125483763@nixpkgs.nixlore.dev>
In-Reply-To: <172774@nixpkgs.nixlore.dev>
References: <172774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172774#issuecomment-1125483763
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since there is a make flag to specify the full path for the firmware blob, why not use the `xow_dongle-firmware` and drop the separate firmware download here altogether? They appear to be referring to the exact same .cab download:

[xow_dongle-firmware](https://github.com/NixOS/nixpkgs/blob/master/pkgs/os-specific/linux/firmware/xow_dongle-firmware/default.nix#L11):
```nix
  src = fetchurl {
    url = "http://download.windowsupdate.com/c/msdownload/update/driver/drvs/2017/07/1cd6a87c-623f-4407-a52d-c31be49e925c_e19f60808bdcbfbd3c3df6be3e71ffc52e43261e.cab";
    sha256 = "013g1zngxffavqrk5jy934q3bdhsv6z05ilfixdn8dj0zy26lwv5";
  };
```
the firmware in this pkg:
```nix
  firmware = fetchurl {
    url = "http://download.windowsupdate.com/c/msdownload/update/driver/drvs/2017/07/1cd6a87c-623f-4407-a52d-c31be49e925c_e19f60808bdcbfbd3c3df6be3e71ffc52e43261e.cab";
    sha256 = "013g1zngxffavqrk5jy934q3bdhsv6z05ilfixdn8dj0zy26lwv5";
  };
```
