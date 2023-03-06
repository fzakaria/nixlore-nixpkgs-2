From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesa: enable vulkan intel drivers on 32bit
Date: Mon, 06 Mar 2023 08:30:51 +0000
Message-ID: <219802.rc1126081838@nixpkgs.nixlore.dev>
In-Reply-To: <219802.rc1126038489@nixpkgs.nixlore.dev>
References: <219802@nixpkgs.nixlore.dev> <219802.rc1126038489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219802#discussion_r1126081838
X-GitHub-Login: vcunat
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

I don't know why there are these inconsistencies between `stdenv.*` and `stdenv.hostPlatform.*`.
