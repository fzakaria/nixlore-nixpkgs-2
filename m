From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Surge-XT: unstable-2021-11-07 -> unstable-2021-12-11
Date: Sat, 11 Dec 2021 15:17:25 +0000
Message-ID: <149487.rc767164155@nixpkgs.nixlore.dev>
In-Reply-To: <149487.patch.65e4745989cc@nixpkgs.nixlore.dev>
References: <149487@nixpkgs.nixlore.dev> <149487.patch.65e4745989cc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149487#discussion_r767164155
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/surge-XT/default.nix b/pkgs/applications/audio/surge-XT/default.nix
> @@ -1,30 +1,70 @@
> [...]
> +    "-DSURGE_JUCE_PATH=${juce-lv2}"
> +  ];
> +
> +  enableParallelBuilding = true;
> +
> +  buildPhase = ''
> +    cmake --build build --target surge-xt_LV2 surge-fx_LV2 surge-xt_Packaged surge-fx_Packaged --parallel
> +  '';

The way this is written does not value the user's configured `nix.buildCores`, or any of your `cmakeFlags`. I was abit started when my system suddenly slowed down, because it consumed all 48 cores instead of just the 6 I configured Nix to use by default. Please try moving the targets into `cmakeFlags`.
```suggestion
```
