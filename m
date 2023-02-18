From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] waydroid: fix icon, shell and iptables
Date: Sat, 18 Feb 2023 16:04:21 +0000
Message-ID: <216473.rc1111054493@nixpkgs.nixlore.dev>
In-Reply-To: <216473.patch.9156d02e9246@nixpkgs.nixlore.dev>
References: <216473@nixpkgs.nixlore.dev> <216473.patch.9156d02e9246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216473#discussion_r1111054493
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/waydroid/default.nix b/pkgs/os-specific/linux/waydroid/default.nix
> @@ -56,8 +58,9 @@ python3Packages.buildPythonApplication rec {
>    preFixup = ''
>      makeWrapperArgs+=("''${gappsWrapperArgs[@]}")
>  
> +    patchShebangs $out/lib/waydroid/data/scripts

```suggestion
    patchShebangs --host $out/lib/waydroid/data/scripts
```
otherwise cross would be broken
