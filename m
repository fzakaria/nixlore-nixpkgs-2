From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/28] libGL: use headers from glvnd
Date: Mon, 05 Apr 2021 14:02:05 +0000
Message-ID: <118479.rc607104583@nixpkgs.nixlore.dev>
In-Reply-To: <118479.patch.acbfd3f7c09e@nixpkgs.nixlore.dev>
References: <118479@nixpkgs.nixlore.dev> <118479.patch.acbfd3f7c09e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118479#discussion_r607104583
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/mesa/default.nix b/pkgs/development/libraries/mesa/default.nix
> @@ -179,20 +180,20 @@ stdenv.mkDerivation {
> [...]
>  
> -    # Update search path used by pkg-config
> -    for pc in $dev/lib/pkgconfig/{d3d,dri,xatracker}.pc; do
> -      if [ -f "$pc" ]; then
> -        substituteInPlace "$pc" --replace $out $drivers
> +    # Move pkg-config files for xatracker libraries to $driversdev
> +    mkdir -p $driversdev/lib/pkgconfig
> +    for pc in lib/pkgconfig/xatracker.pc; do

A dedicated output (`driversdev`) for just `xatracker.pc` seems a bit strange to me. The name of the output is a bit misleading, the actual `xatracker` headers are in the `dev` output (I assume), and this part is difficult to review as we don't know which packages this might break (without running a full nixpkgs-review).
