From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] amdvlk: 2020.Q3.4 -> 2020.Q3.5 and add 32-bit build
Date: Mon, 14 Sep 2020 15:10:29 +0000
Message-ID: <97976.rc488009528@nixpkgs.nixlore.dev>
In-Reply-To: <97976.patch.0dca8d5b1eec@nixpkgs.nixlore.dev>
References: <97976@nixpkgs.nixlore.dev> <97976.patch.0dca8d5b1eec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97976#discussion_r488009528
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/configuration/gpu-accel.xml b/nixos/doc/manual/configuration/gpu-accel.xml
> @@ -137,7 +137,7 @@ Platform Vendor      Advanced Micro Devices, Inc.</screen>
>        <literal>:</literal>. For example:
> 
>        <screen><prompt>$</prompt> export \
> -  VK_ICD_FILENAMES=`nix-build '&lt;nixpkgs&gt;' --no-out-link -A amdvlk`/share/vulkan/icd.d/amd_icd64.json</screen>
> +  VK_ICD_FILENAMES=`nix-build '&lt;nixpkgs&gt;' --no-out-link -A amdvlk`/share/vulkan/icd.d/amd_icd64.json:`nix-build '&lt;nixpkgs&gt;' --no-out-link -A driversi686Linux.amdvlk`/share/vulkan/icd.d/amd_icd32.json</screen>

I now looked at the rendered manual and this looks fairly complex as a first example as a first example of using `VK_ICD_FILENAMES`. I would just leave it as the original, most people should probably be using `extraPackages` anyway.
