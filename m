From: "rmcgibbo" <rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: spacefm crashes on start
Date: Fri, 05 Feb 2021 16:22:49 +0000
Message-ID: <107242.c774135552@nixpkgs.nixlore.dev>
In-Reply-To: <107242@nixpkgs.nixlore.dev>
References: <107242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/107242#issuecomment-774135552
X-GitHub-Login: rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@avdv: Yep, that same binary segfaults for me.
```
$ ./result/bin/spacefm

(spacefm:18508): SpaceFM-WARNING **: 11:21:17.643: No root settings found in /nix/store/qr41viipxxvwr5ixgfxnkwfggzkyz85h-spacefm-1.0.6/etc/spacefm/  Setting a root editor in Preferences should remove this warning on startup.   Otherwise commands run as root may present a security risk.
Segmentation fault (core dumped)

$ realpath result/bin/spacefm
/nix/store/qr41viipxxvwr5ixgfxnkwfggzkyz85h-spacefm-1.0.6/bin/spacefm
```

I'm on
```
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.9.14, NixOS, 20.09.2750.85abeab48b5 (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 ```
