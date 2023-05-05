From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/netboot: use initialRamdisk and prepend the nix store squashfs
Date: Fri, 05 May 2023 13:36:18 +0000
Message-ID: <228810.c1536274284@nixpkgs.nixlore.dev>
In-Reply-To: <228810@nixpkgs.nixlore.dev>
References: <228810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228810#issuecomment-1536274284
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As @alyssais remarked, this strategy cannot succeed:
```
15:11 <qyliss> if we use bootStage2, we get an init.sh that still has @systemConfig@ unsubstituted
15:12 <Raito_Bezarius> Oh :D
15:12 <qyliss> that only happens in system.build.toplevel, which is too late to avoid infinite recursion
[...]
15:14 <qyliss> fundamentally for netboot, stage 2 has to know stage 1 hashes, for /run/booted-system/initrd, and stage 1 has to know stage 2 hashes, so it knows what to pivot into
[...]
15:27 <qyliss> Raito_Bezarius: so I think our options here are to keep pushing with a proper fix, which would mean making the change I've described to what a system directory includes, or we could just have a way to say `virtualisation.initrd = config.system.build.netbootRamdisk`.
```
