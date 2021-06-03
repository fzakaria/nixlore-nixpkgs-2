From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] steam: fix proton versions with pressure-vessel
Date: Thu, 03 Jun 2021 01:12:08 +0000
Message-ID: <114024.rc644415482@nixpkgs.nixlore.dev>
In-Reply-To: <114024.patch.28c968871460@nixpkgs.nixlore.dev>
References: <114024@nixpkgs.nixlore.dev> <114024.patch.28c968871460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114024#discussion_r644415482
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/steam/fhsenv.nix b/pkgs/games/steam/fhsenv.nix
> @@ -251,6 +265,8 @@ in buildFHSUserEnv rec {
>      fi
>  
>      export STEAM_RUNTIME=${if nativeOnly then "0" else "/steamrt"}
> +
> +    export VK_ICD_FILENAMES=/usr/share/vulkan/icd.d/intel_icd.x86_64.json:/usr/share/vulkan/icd.d/intel_icd.i686.json:/usr/share/vulkan/icd.d/lvp_icd.x86_64.json:/usr/share/vulkan/icd.d/lvp_icd.i686.json:/usr/share/vulkan/icd.d/nvidia_icd.json:/usr/share/vulkan/icd.d/nvidia_icd32.json:/usr/share/vulkan/icd.d/radeon_icd.x86_64.json:/usr/share/vulkan/icd.d/radeon_icd.i686.json

This boke Dota2 Vulkan mode (native Linux game) for NixOS 21.05, see:

https://github.com/NixOS/nixpkgs/issues/108598#issuecomment-853485595
