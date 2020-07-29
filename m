From: "skykanin" <skykanin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Applications linked against fontconfig 2.12 do not see fonts on nixos-unstable
Date: Wed, 29 Jul 2020 21:18:12 +0000
Message-ID: <94073.c665933366@nixpkgs.nixlore.dev>
In-Reply-To: <94073@nixpkgs.nixlore.dev>
References: <94073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/94073#issuecomment-665933366
X-GitHub-Login: skykanin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm having the same issue as @heapslip here. Apps like `kitty` and `qbittorrent` won't run because some error in `font.conf`. When I checked what version of `fontconfig` qbit was using I found this

```
➜  ~ nix-store -qR (readlink -f (which qbittorrent))|grep fontconfig
/nix/store/46k2i3j833f9krycvvhf3b8lvsbrqxhh-fontconfig-2.12.6
/nix/store/wrrb96fwf00mfv2fg9zg5w4jvnq58cn1-fontconfig-2.12.6-lib
```
Which is weird cause I use `nixos-unstable` for most of my packages, however I found out that qbit was also installed with `nix-env` so I removed it and checked again.
```
➜  ~ nix-store -qR (readlink -f (which qbittorrent))|grep fontconfig
/nix/store/whh21mr17whyq1mm2h7lzj98ixi4w3ps-fontconfig-2.13.92
/nix/store/7fjg1l821gma1c8vzi91gia7rwpdkd4i-fontconfig-2.13.92-lib
```
Now qbit works normally. However `kitty` is still using the older `2.12.6` version even on the `nixos-unstable` channel so perhaps the issue is that some packages, even on `nixos-unstable` are using the old version of `fontconfig`.

EDIT: Ok, seems like deleting everything from the user environment `nix-env -e '*'` and then rebuilding nixos fixed the issue. Even though some apps like `kitty` still point to `fontconfig-2.12.6`.
