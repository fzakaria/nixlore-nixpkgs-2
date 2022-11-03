From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.rtl8723ds: init at unstable-2022-10-20
Date: Thu, 03 Nov 2022 00:41:32 +0000
Message-ID: <170421.rc1012407790@nixpkgs.nixlore.dev>
In-Reply-To: <170421.patch.98edc9b25318@nixpkgs.nixlore.dev>
References: <170421@nixpkgs.nixlore.dev> <170421.patch.98edc9b25318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170421#discussion_r1012407790
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/rtl8723ds/default.nix b/pkgs/os-specific/linux/rtl8723ds/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +
> +  makeFlags = [
> +    "ARCH=${stdenv.hostPlatform.linuxArch}"
> +  ] ++ lib.optionals (stdenv.hostPlatform != stdenv.buildPlatform) [
> +    "CROSS_COMPILE=${stdenv.cc.targetPrefix}"
> +  ];
> +
> +  prePatch = ''

```suggestion
  postPatch = ''
```
