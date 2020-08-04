From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Applications linked against fontconfig 2.12 do not see fonts on nixos-unstable
Date: Tue, 04 Aug 2020 15:22:38 +0000
Message-ID: <94073.c668661333@nixpkgs.nixlore.dev>
In-Reply-To: <94073@nixpkgs.nixlore.dev>
References: <94073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/94073#issuecomment-668661333
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Running system with fontconfig 2.13.92. Compare fontconfig 2.12.6 from 5717d9d2f7ca0662291910c52f1d7b95b568fec2:

```ShellSession
$ env FC_DEBUG=1024 /nix/store/ljsj10jvi6460aqi13v12lnfa6ad8spl-fontconfig-2.12.6-bin/bin/fc-match mono
FC_DEBUG=1024
	Loading config file from /etc/fonts/2.11/fonts.conf
	Scanning config dir /etc/fonts/2.11/conf.d
	Loading config file from /etc/fonts/2.11/conf.d/00-nixos-cache.conf
	Loading config file from /etc/fonts/2.11/conf.d/10-nixos-rendering.conf
	Loading config file from /etc/fonts/2.11/conf.d/50-user.conf
	Scanning config dir /home/jtojnar/.config/fontconfig/conf.d
	Loading config file from /home/jtojnar/.config/fontconfig/conf.d/78-Reject.conf
	Loading config file from /etc/fonts/2.11/conf.d/52-nixos-default-fonts.conf
	Loading config file from /etc/fonts/2.11/conf.d/53-nixos-reject-type1.conf
	Loading config file from /etc/fonts/2.11/conf.d/53-no-bitmaps.conf
	Scanning config dir /nix/store/8zs8hlgbv9xv4i64pnr5905kq3j9lpm3-fontconfig-2.13.92/etc/fonts/conf.d
	Loading config file from /nix/store/8zs8hlgbv9xv4i64pnr5905kq3j9lpm3-fontconfig-2.13.92/etc/fonts/conf.d/10-hinting-slight.conf
	Loading config file from /nix/store/8zs8hlgbv9xv4i64pnr5905kq3j9lpm3-fontconfig-2.13.92/etc/fonts/conf.d/10-scale-bitmap-fonts.conf
	Loading config file from /nix/store/8zs8hlgbv9xv4i64pnr5905kq3j9lpm3-fontconfig-2.13.92/etc/fonts/conf.d/20-unhint-small-vera.conf
	Loading config file from /nix/store/8zs8hlgbv9xv4i64pnr5905kq3j9lpm3-fontconfig-2.13.92/etc/fonts/conf.d/30-metric-aliases.conf
	Loading config file from /nix/store/8zs8hlgbv9xv4i64pnr5905kq3j9lpm3-fontconfig-2.13.92/etc/fonts/conf.d/40-nonlatin.conf
	Loading config file from /nix/store/8zs8hlgbv9xv4i64pnr5905kq3j9lpm3-fontconfig-2.13.92/etc/fonts/conf.d/45-generic.conf
	Loading config file from /nix/store/8zs8hlgbv9xv4i64pnr5905kq3j9lpm3-fontconfig-2.13.92/etc/fonts/conf.d/45-latin.conf
	Loading config file from /nix/store/8zs8hlgbv9xv4i64pnr5905kq3j9lpm3-fontconfig-2.13.92/etc/fonts/conf.d/49-sansserif.conf
	Loading config file from /nix/store/8zs8hlgbv9xv4i64pnr5905kq3j9lpm3-fontconfig-2.13.92/etc/fonts/conf.d/51-local.conf
	Loading config file from /nix/store/8zs8hlgbv9xv4i64pnr5905kq3j9lpm3-fontconfig-2.13.92/etc/fonts/conf.d/60-generic.conf
	Loading config file from /nix/store/8zs8hlgbv9xv4i64pnr5905kq3j9lpm3-fontconfig-2.13.92/etc/fonts/conf.d/60-latin.conf
	Loading config file from /nix/store/8zs8hlgbv9xv4i64pnr5905kq3j9lpm3-fontconfig-2.13.92/etc/fonts/conf.d/65-fonts-persian.conf
	Loading config file from /nix/store/8zs8hlgbv9xv4i64pnr5905kq3j9lpm3-fontconfig-2.13.92/etc/fonts/conf.d/65-nonlatin.conf
	Loading config file from /nix/store/8zs8hlgbv9xv4i64pnr5905kq3j9lpm3-fontconfig-2.13.92/etc/fonts/conf.d/69-unifont.conf
	Loading config file from /nix/store/8zs8hlgbv9xv4i64pnr5905kq3j9lpm3-fontconfig-2.13.92/etc/fonts/conf.d/80-delicious.conf
	Loading config file from /nix/store/8zs8hlgbv9xv4i64pnr5905kq3j9lpm3-fontconfig-2.13.92/etc/fonts/conf.d/90-synthetic.conf
```

with fontconfig 2.13.92 from 840c782d507d60aaa49aa9e3f6d0b0e780912742:

```ShellSession
$ env FC_DEBUG=1024 fc-match mono
FC_DEBUG=1024
	Loading config file from /etc/fonts/2.11/fonts.conf
	Scanning config dir /etc/fonts/2.11/conf.d
	Loading config file from /etc/fonts/2.11/conf.d/00-nixos-cache.conf
	Loading config file from /etc/fonts/2.11/conf.d/00-nixos-cache.conf done
	Loading config file from /etc/fonts/2.11/conf.d/10-nixos-rendering.conf
	Loading config file from /etc/fonts/2.11/conf.d/10-nixos-rendering.conf done
	Loading config file from /etc/fonts/2.11/conf.d/50-user.conf
	Scanning config dir /home/jtojnar/.config/fontconfig/conf.d
	Loading config file from /home/jtojnar/.config/fontconfig/conf.d/78-Reject.conf
	Loading config file from /home/jtojnar/.config/fontconfig/conf.d/78-Reject.conf done
	Loading config file from /etc/fonts/2.11/conf.d/50-user.conf done
	Loading config file from /etc/fonts/2.11/conf.d/52-nixos-default-fonts.conf
	Loading config file from /etc/fonts/2.11/conf.d/52-nixos-default-fonts.conf done
	Loading config file from /etc/fonts/2.11/conf.d/53-nixos-reject-type1.conf
	Loading config file from /etc/fonts/2.11/conf.d/53-nixos-reject-type1.conf done
	Loading config file from /etc/fonts/2.11/conf.d/53-no-bitmaps.conf
	Loading config file from /etc/fonts/2.11/conf.d/53-no-bitmaps.conf done
	Scanning config dir /nix/store/8zs8hlgbv9xv4i64pnr5905kq3j9lpm3-fontconfig-2.13.92/etc/fonts/conf.d
	Loading config file from /nix/store/8zs8hlgbv9xv4i64pnr5905kq3j9lpm3-fontconfig-2.13.92/etc/fonts/conf.d/10-hinting-slight.conf
	Loading config file from /nix/store/8zs8hlgbv9xv4i64pnr5905kq3j9lpm3-fontconfig-2.13.92/etc/fonts/conf.d/10-hinting-slight.conf done
	Loading config file from /nix/store/8zs8hlgbv9xv4i64pnr5905kq3j9lpm3-fontconfig-2.13.92/etc/fonts/conf.d/10-scale-bitmap-fonts.conf
	Loading config file from /nix/store/8zs8hlgbv9xv4i64pnr5905kq3j9lpm3-fontconfig-2.13.92/etc/fonts/conf.d/10-scale-bitmap-fonts.conf done
	Loading config file from /nix/store/8zs8hlgbv9xv4i64pnr5905kq3j9lpm3-fontconfig-2.13.92/etc/fonts/conf.d/20-unhint-small-vera.conf
	Loading config file from /nix/store/8zs8hlgbv9xv4i64pnr5905kq3j9lpm3-fontconfig-2.13.92/etc/fonts/conf.d/20-unhint-small-vera.conf done
	Loading config file from /nix/store/8zs8hlgbv9xv4i64pnr5905kq3j9lpm3-fontconfig-2.13.92/etc/fonts/conf.d/30-metric-aliases.conf
	Loading config file from /nix/store/8zs8hlgbv9xv4i64pnr5905kq3j9lpm3-fontconfig-2.13.92/etc/fonts/conf.d/30-metric-aliases.conf done
	Loading config file from /nix/store/8zs8hlgbv9xv4i64pnr5905kq3j9lpm3-fontconfig-2.13.92/etc/fonts/conf.d/40-nonlatin.conf
	Loading config file from /nix/store/8zs8hlgbv9xv4i64pnr5905kq3j9lpm3-fontconfig-2.13.92/etc/fonts/conf.d/40-nonlatin.conf done
	Loading config file from /nix/store/8zs8hlgbv9xv4i64pnr5905kq3j9lpm3-fontconfig-2.13.92/etc/fonts/conf.d/45-generic.conf
	Loading config file from /nix/store/8zs8hlgbv9xv4i64pnr5905kq3j9lpm3-fontconfig-2.13.92/etc/fonts/conf.d/45-generic.conf done
	Loading config file from /nix/store/8zs8hlgbv9xv4i64pnr5905kq3j9lpm3-fontconfig-2.13.92/etc/fonts/conf.d/45-latin.conf
	Loading config file from /nix/store/8zs8hlgbv9xv4i64pnr5905kq3j9lpm3-fontconfig-2.13.92/etc/fonts/conf.d/45-latin.conf done
	Loading config file from /nix/store/8zs8hlgbv9xv4i64pnr5905kq3j9lpm3-fontconfig-2.13.92/etc/fonts/conf.d/49-sansserif.conf
	Loading config file from /nix/store/8zs8hlgbv9xv4i64pnr5905kq3j9lpm3-fontconfig-2.13.92/etc/fonts/conf.d/49-sansserif.conf done
	Loading config file from /nix/store/8zs8hlgbv9xv4i64pnr5905kq3j9lpm3-fontconfig-2.13.92/etc/fonts/conf.d/51-local.conf
	Loading config file from /nix/store/8zs8hlgbv9xv4i64pnr5905kq3j9lpm3-fontconfig-2.13.92/etc/fonts/conf.d/51-local.conf done
	Loading config file from /nix/store/8zs8hlgbv9xv4i64pnr5905kq3j9lpm3-fontconfig-2.13.92/etc/fonts/conf.d/60-generic.conf
	Loading config file from /nix/store/8zs8hlgbv9xv4i64pnr5905kq3j9lpm3-fontconfig-2.13.92/etc/fonts/conf.d/60-generic.conf done
	Loading config file from /nix/store/8zs8hlgbv9xv4i64pnr5905kq3j9lpm3-fontconfig-2.13.92/etc/fonts/conf.d/60-latin.conf
	Loading config file from /nix/store/8zs8hlgbv9xv4i64pnr5905kq3j9lpm3-fontconfig-2.13.92/etc/fonts/conf.d/60-latin.conf done
	Loading config file from /nix/store/8zs8hlgbv9xv4i64pnr5905kq3j9lpm3-fontconfig-2.13.92/etc/fonts/conf.d/65-fonts-persian.conf
	Loading config file from /nix/store/8zs8hlgbv9xv4i64pnr5905kq3j9lpm3-fontconfig-2.13.92/etc/fonts/conf.d/65-fonts-persian.conf done
	Loading config file from /nix/store/8zs8hlgbv9xv4i64pnr5905kq3j9lpm3-fontconfig-2.13.92/etc/fonts/conf.d/65-nonlatin.conf
	Loading config file from /nix/store/8zs8hlgbv9xv4i64pnr5905kq3j9lpm3-fontconfig-2.13.92/etc/fonts/conf.d/65-nonlatin.conf done
	Loading config file from /nix/store/8zs8hlgbv9xv4i64pnr5905kq3j9lpm3-fontconfig-2.13.92/etc/fonts/conf.d/69-unifont.conf
	Loading config file from /nix/store/8zs8hlgbv9xv4i64pnr5905kq3j9lpm3-fontconfig-2.13.92/etc/fonts/conf.d/69-unifont.conf done
	Loading config file from /nix/store/8zs8hlgbv9xv4i64pnr5905kq3j9lpm3-fontconfig-2.13.92/etc/fonts/conf.d/80-delicious.conf
	Loading config file from /nix/store/8zs8hlgbv9xv4i64pnr5905kq3j9lpm3-fontconfig-2.13.92/etc/fonts/conf.d/80-delicious.conf done
	Loading config file from /nix/store/8zs8hlgbv9xv4i64pnr5905kq3j9lpm3-fontconfig-2.13.92/etc/fonts/conf.d/90-synthetic.conf
	Loading config file from /nix/store/8zs8hlgbv9xv4i64pnr5905kq3j9lpm3-fontconfig-2.13.92/etc/fonts/conf.d/90-synthetic.conf done
	Loading config file from /etc/fonts/2.11/fonts.conf done
	Scanning config dir /nix/store/whh21mr17whyq1mm2h7lzj98ixi4w3ps-fontconfig-2.13.92/share/fontconfig/conf.avail
	Scanning config file from /nix/store/whh21mr17whyq1mm2h7lzj98ixi4w3ps-fontconfig-2.13.92/share/fontconfig/conf.avail/05-reset-dirs-sample.conf
	Scanning config file from /nix/store/whh21mr17whyq1mm2h7lzj98ixi4w3ps-fontconfig-2.13.92/share/fontconfig/conf.avail/05-reset-dirs-sample.conf done
	Scanning config file from /nix/store/whh21mr17whyq1mm2h7lzj98ixi4w3ps-fontconfig-2.13.92/share/fontconfig/conf.avail/09-autohint-if-no-hinting.conf
	Scanning config file from /nix/store/whh21mr17whyq1mm2h7lzj98ixi4w3ps-fontconfig-2.13.92/share/fontconfig/conf.avail/09-autohint-if-no-hinting.conf done
	Scanning config file from /nix/store/whh21mr17whyq1mm2h7lzj98ixi4w3ps-fontconfig-2.13.92/share/fontconfig/conf.avail/10-autohint.conf
	Scanning config file from /nix/store/whh21mr17whyq1mm2h7lzj98ixi4w3ps-fontconfig-2.13.92/share/fontconfig/conf.avail/10-autohint.conf done
	Scanning config file from /nix/store/whh21mr17whyq1mm2h7lzj98ixi4w3ps-fontconfig-2.13.92/share/fontconfig/conf.avail/10-hinting-full.conf
	Scanning config file from /nix/store/whh21mr17whyq1mm2h7lzj98ixi4w3ps-fontconfig-2.13.92/share/fontconfig/conf.avail/10-hinting-full.conf done
	Scanning config file from /nix/store/whh21mr17whyq1mm2h7lzj98ixi4w3ps-fontconfig-2.13.92/share/fontconfig/conf.avail/10-hinting-medium.conf
	Scanning config file from /nix/store/whh21mr17whyq1mm2h7lzj98ixi4w3ps-fontconfig-2.13.92/share/fontconfig/conf.avail/10-hinting-medium.conf done
	Scanning config file from /nix/store/whh21mr17whyq1mm2h7lzj98ixi4w3ps-fontconfig-2.13.92/share/fontconfig/conf.avail/10-hinting-none.conf
	Scanning config file from /nix/store/whh21mr17whyq1mm2h7lzj98ixi4w3ps-fontconfig-2.13.92/share/fontconfig/conf.avail/10-hinting-none.conf done
	Scanning config file from /nix/store/whh21mr17whyq1mm2h7lzj98ixi4w3ps-fontconfig-2.13.92/share/fontconfig/conf.avail/10-hinting-slight.conf
	Scanning config file from /nix/store/whh21mr17whyq1mm2h7lzj98ixi4w3ps-fontconfig-2.13.92/share/fontconfig/conf.avail/10-hinting-slight.conf done
	Scanning config file from /nix/store/whh21mr17whyq1mm2h7lzj98ixi4w3ps-fontconfig-2.13.92/share/fontconfig/conf.avail/10-no-sub-pixel.conf
	Scanning config file from /nix/store/whh21mr17whyq1mm2h7lzj98ixi4w3ps-fontconfig-2.13.92/share/fontconfig/conf.avail/10-no-sub-pixel.conf done
	Scanning config file from /nix/store/whh21mr17whyq1mm2h7lzj98ixi4w3ps-fontconfig-2.13.92/share/fontconfig/conf.avail/10-scale-bitmap-fonts.conf
	Scanning config file from /nix/store/whh21mr17whyq1mm2h7lzj98ixi4w3ps-fontconfig-2.13.92/share/fontconfig/conf.avail/10-scale-bitmap-fonts.conf done
	Scanning config file from /nix/store/whh21mr17whyq1mm2h7lzj98ixi4w3ps-fontconfig-2.13.92/share/fontconfig/conf.avail/10-sub-pixel-bgr.conf
	Scanning config file from /nix/store/whh21mr17whyq1mm2h7lzj98ixi4w3ps-fontconfig-2.13.92/share/fontconfig/conf.avail/10-sub-pixel-bgr.conf done
	Scanning config file from /nix/store/whh21mr17whyq1mm2h7lzj98ixi4w3ps-fontconfig-2.13.92/share/fontconfig/conf.avail/10-sub-pixel-rgb.conf
	Scanning config file from /nix/store/whh21mr17whyq1mm2h7lzj98ixi4w3ps-fontconfig-2.13.92/share/fontconfig/conf.avail/10-sub-pixel-rgb.conf done
	Scanning config file from /nix/store/whh21mr17whyq1mm2h7lzj98ixi4w3ps-fontconfig-2.13.92/share/fontconfig/conf.avail/10-sub-pixel-vbgr.conf
	Scanning config file from /nix/store/whh21mr17whyq1mm2h7lzj98ixi4w3ps-fontconfig-2.13.92/share/fontconfig/conf.avail/10-sub-pixel-vbgr.conf done
	Scanning config file from /nix/store/whh21mr17whyq1mm2h7lzj98ixi4w3ps-fontconfig-2.13.92/share/fontconfig/conf.avail/10-sub-pixel-vrgb.conf
	Scanning config file from /nix/store/whh21mr17whyq1mm2h7lzj98ixi4w3ps-fontconfig-2.13.92/share/fontconfig/conf.avail/10-sub-pixel-vrgb.conf done
	Scanning config file from /nix/store/whh21mr17whyq1mm2h7lzj98ixi4w3ps-fontconfig-2.13.92/share/fontconfig/conf.avail/10-unhinted.conf
	Scanning config file from /nix/store/whh21mr17whyq1mm2h7lzj98ixi4w3ps-fontconfig-2.13.92/share/fontconfig/conf.avail/10-unhinted.conf done
	Scanning config file from /nix/store/whh21mr17whyq1mm2h7lzj98ixi4w3ps-fontconfig-2.13.92/share/fontconfig/conf.avail/11-lcdfilter-default.conf
	Scanning config file from /nix/store/whh21mr17whyq1mm2h7lzj98ixi4w3ps-fontconfig-2.13.92/share/fontconfig/conf.avail/11-lcdfilter-default.conf done
	Scanning config file from /nix/store/whh21mr17whyq1mm2h7lzj98ixi4w3ps-fontconfig-2.13.92/share/fontconfig/conf.avail/11-lcdfilter-legacy.conf
	Scanning config file from /nix/store/whh21mr17whyq1mm2h7lzj98ixi4w3ps-fontconfig-2.13.92/share/fontconfig/conf.avail/11-lcdfilter-legacy.conf done
	Scanning config file from /nix/store/whh21mr17whyq1mm2h7lzj98ixi4w3ps-fontconfig-2.13.92/share/fontconfig/conf.avail/11-lcdfilter-light.conf
	Scanning config file from /nix/store/whh21mr17whyq1mm2h7lzj98ixi4w3ps-fontconfig-2.13.92/share/fontconfig/conf.avail/11-lcdfilter-light.conf done
	Scanning config file from /nix/store/whh21mr17whyq1mm2h7lzj98ixi4w3ps-fontconfig-2.13.92/share/fontconfig/conf.avail/20-unhint-small-vera.conf
	Scanning config file from /nix/store/whh21mr17whyq1mm2h7lzj98ixi4w3ps-fontconfig-2.13.92/share/fontconfig/conf.avail/20-unhint-small-vera.conf done
	Scanning config file from /nix/store/whh21mr17whyq1mm2h7lzj98ixi4w3ps-fontconfig-2.13.92/share/fontconfig/conf.avail/25-unhint-nonlatin.conf
	Scanning config file from /nix/store/whh21mr17whyq1mm2h7lzj98ixi4w3ps-fontconfig-2.13.92/share/fontconfig/conf.avail/25-unhint-nonlatin.conf done
	Scanning config file from /nix/store/whh21mr17whyq1mm2h7lzj98ixi4w3ps-fontconfig-2.13.92/share/fontconfig/conf.avail/30-metric-aliases.conf
	Scanning config file from /nix/store/whh21mr17whyq1mm2h7lzj98ixi4w3ps-fontconfig-2.13.92/share/fontconfig/conf.avail/30-metric-aliases.conf done
	Scanning config file from /nix/store/whh21mr17whyq1mm2h7lzj98ixi4w3ps-fontconfig-2.13.92/share/fontconfig/conf.avail/35-lang-normalize.conf
	Scanning config file from /nix/store/whh21mr17whyq1mm2h7lzj98ixi4w3ps-fontconfig-2.13.92/share/fontconfig/conf.avail/35-lang-normalize.conf done
	Scanning config file from /nix/store/whh21mr17whyq1mm2h7lzj98ixi4w3ps-fontconfig-2.13.92/share/fontconfig/conf.avail/40-nonlatin.conf
	Scanning config file from /nix/store/whh21mr17whyq1mm2h7lzj98ixi4w3ps-fontconfig-2.13.92/share/fontconfig/conf.avail/40-nonlatin.conf done
	Scanning config file from /nix/store/whh21mr17whyq1mm2h7lzj98ixi4w3ps-fontconfig-2.13.92/share/fontconfig/conf.avail/45-generic.conf
	Scanning config file from /nix/store/whh21mr17whyq1mm2h7lzj98ixi4w3ps-fontconfig-2.13.92/share/fontconfig/conf.avail/45-generic.conf done
	Scanning config file from /nix/store/whh21mr17whyq1mm2h7lzj98ixi4w3ps-fontconfig-2.13.92/share/fontconfig/conf.avail/45-latin.conf
	Scanning config file from /nix/store/whh21mr17whyq1mm2h7lzj98ixi4w3ps-fontconfig-2.13.92/share/fontconfig/conf.avail/45-latin.conf done
	Scanning config file from /nix/store/whh21mr17whyq1mm2h7lzj98ixi4w3ps-fontconfig-2.13.92/share/fontconfig/conf.avail/49-sansserif.conf
	Scanning config file from /nix/store/whh21mr17whyq1mm2h7lzj98ixi4w3ps-fontconfig-2.13.92/share/fontconfig/conf.avail/49-sansserif.conf done
	Scanning config file from /nix/store/whh21mr17whyq1mm2h7lzj98ixi4w3ps-fontconfig-2.13.92/share/fontconfig/conf.avail/50-user.conf
	Scanning config file from /nix/store/whh21mr17whyq1mm2h7lzj98ixi4w3ps-fontconfig-2.13.92/share/fontconfig/conf.avail/50-user.conf done
	Scanning config file from /nix/store/whh21mr17whyq1mm2h7lzj98ixi4w3ps-fontconfig-2.13.92/share/fontconfig/conf.avail/51-local.conf
	Scanning config file from /nix/store/whh21mr17whyq1mm2h7lzj98ixi4w3ps-fontconfig-2.13.92/share/fontconfig/conf.avail/51-local.conf done
	Scanning config file from /nix/store/whh21mr17whyq1mm2h7lzj98ixi4w3ps-fontconfig-2.13.92/share/fontconfig/conf.avail/60-generic.conf
	Scanning config file from /nix/store/whh21mr17whyq1mm2h7lzj98ixi4w3ps-fontconfig-2.13.92/share/fontconfig/conf.avail/60-generic.conf done
	Scanning config file from /nix/store/whh21mr17whyq1mm2h7lzj98ixi4w3ps-fontconfig-2.13.92/share/fontconfig/conf.avail/60-latin.conf
	Scanning config file from /nix/store/whh21mr17whyq1mm2h7lzj98ixi4w3ps-fontconfig-2.13.92/share/fontconfig/conf.avail/60-latin.conf done
	Scanning config file from /nix/store/whh21mr17whyq1mm2h7lzj98ixi4w3ps-fontconfig-2.13.92/share/fontconfig/conf.avail/65-fonts-persian.conf
	Scanning config file from /nix/store/whh21mr17whyq1mm2h7lzj98ixi4w3ps-fontconfig-2.13.92/share/fontconfig/conf.avail/65-fonts-persian.conf done
	Scanning config file from /nix/store/whh21mr17whyq1mm2h7lzj98ixi4w3ps-fontconfig-2.13.92/share/fontconfig/conf.avail/65-khmer.conf
	Scanning config file from /nix/store/whh21mr17whyq1mm2h7lzj98ixi4w3ps-fontconfig-2.13.92/share/fontconfig/conf.avail/65-khmer.conf done
	Scanning config file from /nix/store/whh21mr17whyq1mm2h7lzj98ixi4w3ps-fontconfig-2.13.92/share/fontconfig/conf.avail/65-nonlatin.conf
	Scanning config file from /nix/store/whh21mr17whyq1mm2h7lzj98ixi4w3ps-fontconfig-2.13.92/share/fontconfig/conf.avail/65-nonlatin.conf done
	Scanning config file from /nix/store/whh21mr17whyq1mm2h7lzj98ixi4w3ps-fontconfig-2.13.92/share/fontconfig/conf.avail/69-unifont.conf
	Scanning config file from /nix/store/whh21mr17whyq1mm2h7lzj98ixi4w3ps-fontconfig-2.13.92/share/fontconfig/conf.avail/69-unifont.conf done
	Scanning config file from /nix/store/whh21mr17whyq1mm2h7lzj98ixi4w3ps-fontconfig-2.13.92/share/fontconfig/conf.avail/70-no-bitmaps.conf
	Scanning config file from /nix/store/whh21mr17whyq1mm2h7lzj98ixi4w3ps-fontconfig-2.13.92/share/fontconfig/conf.avail/70-no-bitmaps.conf done
	Scanning config file from /nix/store/whh21mr17whyq1mm2h7lzj98ixi4w3ps-fontconfig-2.13.92/share/fontconfig/conf.avail/70-yes-bitmaps.conf
	Scanning config file from /nix/store/whh21mr17whyq1mm2h7lzj98ixi4w3ps-fontconfig-2.13.92/share/fontconfig/conf.avail/70-yes-bitmaps.conf done
	Scanning config file from /nix/store/whh21mr17whyq1mm2h7lzj98ixi4w3ps-fontconfig-2.13.92/share/fontconfig/conf.avail/80-delicious.conf
	Scanning config file from /nix/store/whh21mr17whyq1mm2h7lzj98ixi4w3ps-fontconfig-2.13.92/share/fontconfig/conf.avail/80-delicious.conf done
	Scanning config file from /nix/store/whh21mr17whyq1mm2h7lzj98ixi4w3ps-fontconfig-2.13.92/share/fontconfig/conf.avail/90-synthetic.conf
	Scanning config file from /nix/store/whh21mr17whyq1mm2h7lzj98ixi4w3ps-fontconfig-2.13.92/share/fontconfig/conf.avail/90-synthetic.conf done
DejaVuSansMono.ttf: "DejaVu Sans Mono" "Book"
