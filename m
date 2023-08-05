From: "alex-nt" <alex-nt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Aarch64 SD images missing pi-zero-2.dtb file require to boot.
Date: Sat, 05 Aug 2023 10:53:05 +0000
Message-ID: <216886.c1666470609@nixpkgs.nixlore.dev>
In-Reply-To: <216886@nixpkgs.nixlore.dev>
References: <216886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/216886#issuecomment-1666470609
X-GitHub-Login: alex-nt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@plmercereau many thanks, I used your config and added it to my fork of nixpkgs here: https://github.com/NixOS/nixpkgs/compare/release-23.05...alex-nt:nixpkgs:feature-23.05-rpi?expand=1

Using `sd-image-aarch64-new-kernel-no-zfs-installer.nix` everything works! But whenever I try the rpi kernel via 
```nix
boot = {
    kernelPackages = pkgs.linuxPackages_rpi3;
}
```
I loose wifi (wlan0 fails to init). I've been using a fork of nixpkgs since 2022-12 till now on RPI02w, latest kernel always provided usable results compared with the rpi provided one. I wonder what I keep messing up.
