From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Raspberry Pi 3 B+ can't boot with latest kernel 5.7.19
Date: Thu, 15 Oct 2020 08:23:25 +0000
Message-ID: <97064.c708986741@nixpkgs.nixlore.dev>
In-Reply-To: <97064@nixpkgs.nixlore.dev>
References: <97064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/97064#issuecomment-708986741
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can confirm this issue. My current workaround is to use:

```
boot.kernelPackages = pkgs.linuxPackages_rpi3; # v4.19.118 on my system
```

or:

```
boot.kernelPackages = pkgs.linuxPackages; # at the time of writing v5.4.66
```

instead of:

```
boot.kernelPackages = pkgs.linuxPackages_latest; # at the time of writing v5.8.11
```

Note that hdmi does not display the boot for `pkgs.linuxPackages` but with `pkgs.linuxPackages_rpi3`, it works after a while however.
