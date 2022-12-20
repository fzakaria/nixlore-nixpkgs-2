From: "jyooru" <jyooru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_xorg.xorgserver:_1.20.14_=E2=86=92_21.1.7?=
Date: Tue, 20 Dec 2022 22:03:50 +0000
Message-ID: <206805.c1360380079@nixpkgs.nixlore.dev>
In-Reply-To: <206805@nixpkgs.nixlore.dev>
References: <206805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206805#issuecomment-1360380079
X-GitHub-Login: jyooru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm sorry, I didn't realise they would be different. I got the bad configuration file by evaluating `services.xserver.config`, without realising that there was more modifications made before it was passed to X. Here's the actual configuration:

[xserver-bad.txt](https://github.com/NixOS/nixpkgs/files/10272995/xserver-bad.txt)

This time, no missing modules.
```diff
8,16c8,17
<   ModulePath "/nix/store/52b3q5ysi4gn116fch9if766rl2b392f-xf86-video-amdgpu-21.0.0/lib/xorg/modules/drivers"
<   ModulePath "/nix/store/p1dp105wddz3zsw3d2zdvi64pbfvv833-xf86-video-ati-5eba006e4129e8015b822f9e1d2f1e613e252cda/lib/xorg/modules/drivers"
<   ModulePath "/nix/store/vrhl14i29c36b23hqshkg1gg5ivc0gbp-xf86-video-nouveau-3ee7cbca8f9144a3bb5be7f71ce70558f548d268/lib/xorg/modules/drivers"
<   ModulePath "/nix/store/7hli12a0wl78ifxsb6gpplwz8q7k7hif-xf86-video-fbdev-0.5.0/lib/xorg/modules/drivers"
<   ModulePath "/nix/store/0xm0zaa6sa8b2k4sbcy6kzwk2a31yf9h-xorg-server-1.20.14/lib/xorg/modules"
<   ModulePath "/nix/store/0xm0zaa6sa8b2k4sbcy6kzwk2a31yf9h-xorg-server-1.20.14/lib/xorg/modules/drivers"
<   ModulePath "/nix/store/0xm0zaa6sa8b2k4sbcy6kzwk2a31yf9h-xorg-server-1.20.14/lib/xorg/modules/extensions"
<   ModulePath "/nix/store/kai7zafpiyyx20lip01s8517kvmj851c-xf86-input-evdev-2.10.6/lib/xorg/modules/input"
<   ModulePath "/nix/store/s6zg7cyynhjm3agv63jkp3wf634yr34l-xf86-input-libinput-1.2.0/lib/xorg/modules/input"
---
>   ModulePath "/nix/store/aacfasgbnz6dij3h5ifza52vcgw6xn99-xf86-video-amdgpu-21.0.0/lib/xorg/modules/drivers"
>   ModulePath "/nix/store/y823j138xv2lm4ikq6yczxavvyd7lbry-xf86-video-ati-5eba006e4129e8015b822f9e1d2f1e613e252cda/lib/xorg/modules/drivers"
>   ModulePath "/nix/store/w0qs3l92bzhs62dr2x7rabdvh3g9zbid-xf86-video-nouveau-3ee7cbca8f9144a3bb5be7f71ce70558f548d268/lib/xorg/modules/drivers"
>   ModulePath "/nix/store/ha28fhy72qn7jc9qmfn4xgzwn6wajjcg-xf86-video-fbdev-0.5.0/lib/xorg/modules/drivers"
>   ModulePath "/nix/store/cpycrl4bi71cnmzkg14nzifff0xr44af-xorg-server-21.1.5/lib/xorg/modules"
>   ModulePath "/nix/store/cpycrl4bi71cnmzkg14nzifff0xr44af-xorg-server-21.1.5/lib/xorg/modules/drivers"
>   ModulePath "/nix/store/cpycrl4bi71cnmzkg14nzifff0xr44af-xorg-server-21.1.5/lib/xorg/modules/input"
>   ModulePath "/nix/store/cpycrl4bi71cnmzkg14nzifff0xr44af-xorg-server-21.1.5/lib/xorg/modules/extensions"
>   ModulePath "/nix/store/07qkfryfbfj612m7aln4vsbaam682h5f-xf86-input-evdev-2.10.6/lib/xorg/modules/input"
>   ModulePath "/nix/store/41xhkggwpizl95y3x1g0a42kicz53inw-xf86-input-libinput-1.2.0/lib/xorg/modules/input"
```
