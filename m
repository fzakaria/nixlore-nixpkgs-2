From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] surge: 1.8.1 -> 1.9.0
Date: Mon, 24 May 2021 04:40:43 +0000
Message-ID: <123937.rc637682859@nixpkgs.nixlore.dev>
In-Reply-To: <123937.rc637412171@nixpkgs.nixlore.dev>
References: <123937@nixpkgs.nixlore.dev> <123937.rc637412171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123937#discussion_r637682859
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/surge/default.nix b/pkgs/applications/audio/surge/default.nix
> @@ -1,41 +1,46 @@
> [...]
> +
>    installPhase = ''
> -    mkdir -p $out/lib/lv2 $out/lib/vst3 $out/share/surge
> -    cp -r surge_products/Surge.lv2 $out/lib/lv2/
> -    cp -r surge_products/Surge.vst3 $out/lib/vst3/
> -    cp -r ../resources/data/* $out/share/surge/
> +    cd ..
> +    cmake --build build --config Release --target install-everything-global

oh, not sure if there is one.

I think it's fine as is
