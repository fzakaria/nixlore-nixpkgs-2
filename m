From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesa: enable vulkan intel drivers on 32bit
Date: Mon, 06 Mar 2023 08:24:33 +0000
Message-ID: <219802.rc1126075321@nixpkgs.nixlore.dev>
In-Reply-To: <219802.rc1126038489@nixpkgs.nixlore.dev>
References: <219802@nixpkgs.nixlore.dev> <219802.rc1126038489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219802#discussion_r1126075321
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/mesa/default.nix b/pkgs/development/libraries/mesa/default.nix
> @@ -51,9 +51,9 @@
>        "imagination-experimental" # PowerVR Rogue (currently N/A)
>        "panfrost" # ARM Mali Midgard and up (T/G series)
>      ]
> -    ++ lib.optionals stdenv.isx86_64 [
> -      "intel" # Intel (aka ANV), could work on non-x86_64 with PCIe cards, but doesn't build as of 22.3.4
> -      "intel_hasvk" # Intel Haswell/Broadwell, experimental, x86_64 only
> +    ++ lib.optionals (stdenv.isx86_64 || stdenv.isx86_32) [

That one does not exists:

```
nix-repl> pkgs.stdenv.is    
pkgs.stdenv.is32bit      pkgs.stdenv.isAarch64    pkgs.stdenv.isCygwin     pkgs.stdenv.isLinux      pkgs.stdenv.isSunOS      pkgs.stdenv.isx86_64
pkgs.stdenv.is64bit      pkgs.stdenv.isBSD        pkgs.stdenv.isDarwin     pkgs.stdenv.isMips       pkgs.stdenv.isi686
pkgs.stdenv.isAarch32    pkgs.stdenv.isBigEndian  pkgs.stdenv.isFreeBSD    pkgs.stdenv.isOpenBSD    pkgs.stdenv.isx86_32
```
