From: "chrissound" <chrissound@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: r8125 ethernet driver
Date: Sat, 03 Dec 2022 15:28:06 +0000
Message-ID: <122029.c1336182953@nixpkgs.nixlore.dev>
In-Reply-To: <122029@nixpkgs.nixlore.dev>
References: <122029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/122029#issuecomment-1336182953
X-GitHub-Login: chrissound
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried to use the following:

```
  boot.kernelPackages = pkgs.linuxPackages_5_4;
  boot.extraModulePackages = with config.boot.kernelPackages; [ r8125 ];
```

I had to use 5.4 kernel as it's broken for 5.5 according to https://github.com/NixOS/nixpkgs/pull/85669#issuecomment-621265172

However the ethernet still does not seem to work... (According to `sudo lshw -C network` and `lsmod | grep 8125`).
