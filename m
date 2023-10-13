From: "hmenke" <hmenke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Ppsspp
Date: Fri, 13 Oct 2023 09:07:03 +0000
Message-ID: <260815.rc1357990616@nixpkgs.nixlore.dev>
In-Reply-To: <260815.patch.319184abc38d@nixpkgs.nixlore.dev>
References: <260815@nixpkgs.nixlore.dev> <260815.patch.319184abc38d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260815#discussion_r1357990616
X-GitHub-Login: hmenke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -2736,9 +2736,10 @@ with pkgs;
> [...]
>    pcsxr = callPackage ../applications/emulators/pcsxr { };
>  
> -  ppsspp = callPackage ../applications/emulators/ppsspp { };
> -
> -  ppsspp-sdl = ppsspp;
> +  ppsspp-sdl = ppsspp.override {
> +    enableQt = false;
> +    enableVulkan = true;

This is the default already. Am I missing something?
