From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: undefined reference to `xcb_res_query_client_ids_reply'
Date: Wed, 25 Jan 2023 06:17:51 +0000
Message-ID: <212519.c1403150002@nixpkgs.nixlore.dev>
In-Reply-To: <212519@nixpkgs.nixlore.dev>
References: <212519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/212519#issuecomment-1403150002
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `dev` output of `xorg.libxcb` provides `<xcb/res.h>`:
```
[nix-shell:~/devel/nixpkgs]$ nix-build --no-out-link . -A xorg.libxcb.dev
/nix/store/qwqr54jpsdza72kwy4nmbkhh4kpmhfxa-libxcb-1.14-dev

[nix-shell:~/devel/nixpkgs]$ ll /nix/store/qwqr54jpsdza72kwy4nmbkhh4kpmhfxa-libxcb-1.14-dev/include/xcb/res.h 
-r--r--r-- 1 root root 24K Jan  1  1970 /nix/store/qwqr54jpsdza72kwy4nmbkhh4kpmhfxa-libxcb-1.14-dev/include/xcb/res.h
```
And `libxcb-res.so` should have `xcb_res_query_client_ids_reply`:
```
[nix-shell:~/devel/nixpkgs]$ nix-build --no-out-link . -A xorg.libxcb.out
/nix/store/7279wl3i1d4yd2xlrmalkgjq75q1q1br-libxcb-1.14

[nix-shell:~/devel/nixpkgs]$ nm -gD /nix/store/7279wl3i1d4yd2xlrmalkgjq75q1q1br-libxcb-1.14/lib/libxcb-res.so | grep xcb_res_query_client_ids_reply
00000000000029a0 T xcb_res_query_client_ids_reply
```
