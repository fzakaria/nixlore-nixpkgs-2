From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aarch64-support for NVIDIA closed and open source drivers
Date: Tue, 11 Apr 2023 15:01:59 +0000
Message-ID: <225741.rc1162957579@nixpkgs.nixlore.dev>
In-Reply-To: <225741.rc1162897599@nixpkgs.nixlore.dev>
References: <225741@nixpkgs.nixlore.dev> <225741.rc1162897599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225741#discussion_r1162957579
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/nvidia-x11/open.nix b/pkgs/os-specific/linux/nvidia-x11/open.nix
> @@ -24,6 +24,11 @@ stdenv.mkDerivation {
>      "SYSSRC=${kernel.dev}/lib/modules/${kernel.modDirVersion}/source"
>      "SYSOUT=${kernel.dev}/lib/modules/${kernel.modDirVersion}/build"
>      "MODLIB=$(out)/lib/modules/${kernel.modDirVersion}"
> +  ] ++ lib.optionals (stdenv.buildPlatform != stdenv.hostPlatform) [

It might be a good idea to set this variable during native builds as well, since the makefile otherwise tries to do runtime detection using `uname`: https://github.com/NVIDIA/open-gpu-kernel-modules/blob/6dd092ddb7c165fb1ec48b937fa6b33daa37f9c1/utils.mk#L138
