From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uhhyou.lv2: init at unstable-2020-07-31
Date: Sun, 31 May 2020 18:25:58 +0000
Message-ID: <89171.rc432971713@nixpkgs.nixlore.dev>
In-Reply-To: <89171.patch.f0e9e1b3a2cb@nixpkgs.nixlore.dev>
References: <89171@nixpkgs.nixlore.dev> <89171.patch.f0e9e1b3a2cb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89171#discussion_r432971713
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/uhhyou.lv2/default.nix b/pkgs/applications/audio/uhhyou.lv2/default.nix
> @@ -0,0 +1,75 @@
> [...]
> +    # patchShebangs dpf/utils/generate-ttl.sh
> +    patchShebangs generate-ttl.sh
> +    cp patch/NanoVG.cpp lib/DPF/dgl/src/NanoVG.cpp
> +  '';
> +
> +  enableParallelBuilding = true;
> +
> +  installPhase = ''

Why not remove it and let `make install` do it all? Upstream seems to be very instructive: https://github.com/ryukau/LV2Plugins#building
