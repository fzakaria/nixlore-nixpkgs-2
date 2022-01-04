From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu: add meta.mainProgram
Date: Tue, 04 Jan 2022 15:22:18 +0000
Message-ID: <153425.rc778165948@nixpkgs.nixlore.dev>
In-Reply-To: <153425.patch.80b3160c2197@nixpkgs.nixlore.dev>
References: <153425@nixpkgs.nixlore.dev> <153425.patch.80b3160c2197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153425#discussion_r778165948
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/qemu/default.nix b/pkgs/applications/virtualization/qemu/default.nix
> @@ -283,6 +283,7 @@ stdenv.mkDerivation rec {
>      homepage = "http://www.qemu.org/";
>      description = "A generic and open source machine emulator and virtualizer";
>      license = licenses.gpl2Plus;
> +    mainProgram = "qemu-system-${stdenv.hostPlatform.qemuArch}";

Sorry, please go back to `qemu-kvm` since it always exist and it is smart enough to figure out if KVM is available or not.
