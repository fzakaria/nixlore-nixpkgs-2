From: "samuelgrf" <samuelgrf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rtlwifi_new: fix build & rename to rtw88
Date: Sat, 20 Mar 2021 07:06:49 +0000
Message-ID: <116292.rc598074956@nixpkgs.nixlore.dev>
In-Reply-To: <116292.rc598008072@nixpkgs.nixlore.dev>
References: <116292@nixpkgs.nixlore.dev> <116292.rc598008072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116292#discussion_r598074956
X-GitHub-Login: samuelgrf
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

Thats much cleaner, I don't know why I didn't think of that.
Thanks for taking the time to review this btw!
