From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rtlwifi_new: fix build & rename to rtw88
Date: Sun, 14 Mar 2021 16:41:00 +0000
Message-ID: <116292.rc593927857@nixpkgs.nixlore.dev>
In-Reply-To: <116292.patch.5a40af2df256@nixpkgs.nixlore.dev>
References: <116292@nixpkgs.nixlore.dev> <116292.patch.5a40af2df256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116292#discussion_r593927857
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -19601,7 +19601,8 @@ in
>  
>      rtl8821cu = callPackage ../os-specific/linux/rtl8821cu { };
>  
> -    rtlwifi_new = callPackage ../os-specific/linux/rtlwifi_new { };
> +    rtw88 = if lib.versionAtLeast kernel.version "4.14" then callPackage ../os-specific/linux/rtw88 { } else null;
> +    rtlwifi_new = throw "rtlwifi_new has been renamed to rtw88"; # added 2021-03-14

```suggestion
```
