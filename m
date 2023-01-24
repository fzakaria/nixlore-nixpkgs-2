From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vmm_clock: 0.1.0 -> 0.2.0
Date: Tue, 24 Jan 2023 17:51:09 +0000
Message-ID: <207112.rc1085685371@nixpkgs.nixlore.dev>
In-Reply-To: <207112.patch.921664da3fdf@nixpkgs.nixlore.dev>
References: <207112@nixpkgs.nixlore.dev> <207112.patch.921664da3fdf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207112#discussion_r1085685371
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/vmm_clock/default.nix b/pkgs/os-specific/linux/vmm_clock/default.nix
> @@ -26,7 +26,7 @@ stdenv.mkDerivation rec {
>    ];
>  
>    meta = with lib; {
> -    broken = kernel.kernelOlder "4.19";
> +    broken = kernel.kernelOlder "3.10";

All of these kernels (older than 3.10) are EOL and not in in nixpkgs anymore, so we could IMO just drop this check.
