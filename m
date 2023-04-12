From: "mikatammi" <mikatammi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aarch64-support for NVIDIA closed and open source drivers
Date: Wed, 12 Apr 2023 09:15:27 +0000
Message-ID: <225741.rc1163854335@nixpkgs.nixlore.dev>
In-Reply-To: <225741.rc1162897599@nixpkgs.nixlore.dev>
References: <225741@nixpkgs.nixlore.dev> <225741.rc1162897599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225741#discussion_r1163854335
X-GitHub-Login: mikatammi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/nvidia-x11/open.nix b/pkgs/os-specific/linux/nvidia-x11/open.nix
> @@ -24,6 +24,11 @@ stdenv.mkDerivation {
>      "SYSSRC=${kernel.dev}/lib/modules/${kernel.modDirVersion}/source"
>      "SYSOUT=${kernel.dev}/lib/modules/${kernel.modDirVersion}/build"
>      "MODLIB=$(out)/lib/modules/${kernel.modDirVersion}"
> +  ] ++ lib.optionals (stdenv.buildPlatform != stdenv.hostPlatform) [

Closed-source driver seems to build just fine without the flag. I didn't test the cross-compiled driver though. But I changed it so now that it is always set
