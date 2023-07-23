From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xash3d: init at unstable-2023-06-13
Date: Sun, 23 Jul 2023 16:06:27 +0000
Message-ID: <238392.rc1271474334@nixpkgs.nixlore.dev>
In-Reply-To: <238392.patch.6c490dca2333@nixpkgs.nixlore.dev>
References: <238392@nixpkgs.nixlore.dev> <238392.patch.6c490dca2333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238392#discussion_r1271474334
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/xash3d/hlsdk.nix b/pkgs/games/xash3d/hlsdk.nix
> @@ -0,0 +1,54 @@
> [...]
> +    "-DCROWBAR_FIX_RAPID_CROWBAR=${cmakeBool enableBugfixes}"
> +    "-DGAUSS_OVERCHARGE_FIX=${cmakeBool enableBugfixes}"
> +    "-DTRIPMINE_BEAM_DUPLICATION_FIX=${cmakeBool enableBugfixes}"
> +    "-DHANDGRENADE_DEPLOY_FIX=${cmakeBool enableBugfixes}"
> +    "-DWEAPONS_ANIMATION_TIMES_FIX=${cmakeBool enableBugfixes}"
> +    "-DCROWBAR_IDLE_ANIM=${cmakeBool enableCrowbarIdleAnim}"
> +  ] ++ (optional stdenv.is64bit "-D64BIT=ON")
> +  ;

```suggestion
  ] ++ lib.optional stdenv.is64bit "-D64BIT=ON";
```
