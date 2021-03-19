From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rtlwifi_new: fix build & rename to rtw88
Date: Fri, 19 Mar 2021 22:38:05 +0000
Message-ID: <116292.rc598008072@nixpkgs.nixlore.dev>
In-Reply-To: <116292.patch.5a40af2df256@nixpkgs.nixlore.dev>
References: <116292@nixpkgs.nixlore.dev> <116292.patch.5a40af2df256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116292#discussion_r598008072
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -19601,7 +19601,11 @@ in
>  
>      rtl8821cu = callPackage ../os-specific/linux/rtl8821cu { };
>  
> -    rtlwifi_new = callPackage ../os-specific/linux/rtlwifi_new { };
> +    rtw88 = if lib.versionAtLeast kernel.version "4.14"
> +    then callPackage ../os-specific/linux/rtw88 { }
> +    else (callPackage ../os-specific/linux/rtw88 { }).overrideAttrs (_: { meta.broken = true; });

Why are you not setting meta broken in the package itself? An example https://github.com/NixOS/nixpkgs/blob/8cb1afae1b57daeeb248ce54534398ccb9fd4e2d/pkgs/os-specific/linux/ena/default.nix#L44
