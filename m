From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aarch64-support for NVIDIA closed and open source drivers
Date: Tue, 11 Apr 2023 14:23:11 +0000
Message-ID: <225741.rc1162897599@nixpkgs.nixlore.dev>
In-Reply-To: <225741.patch.2a6b15d371f3@nixpkgs.nixlore.dev>
References: <225741@nixpkgs.nixlore.dev> <225741.patch.2a6b15d371f3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225741#discussion_r1162897599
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

This appears to be a nvidia-specific variable for cross-compilation support. It is probably a good idea to add a comment since a future maintainer might wonder why that isn't handled by the cc-wrapper.

Additionally wouldn't this be required for the closed-source driver as well?
