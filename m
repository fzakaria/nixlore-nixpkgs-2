From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu: add meta.mainProgram
Date: Tue, 04 Jan 2022 15:19:15 +0000
Message-ID: <153425.rc778163369@nixpkgs.nixlore.dev>
In-Reply-To: <153425.rc778146183@nixpkgs.nixlore.dev>
References: <153425@nixpkgs.nixlore.dev> <153425.rc778146183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153425#discussion_r778163369
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/qemu/default.nix b/pkgs/applications/virtualization/qemu/default.nix
> @@ -283,6 +283,7 @@ stdenv.mkDerivation rec {
>      homepage = "http://www.qemu.org/";
>      description = "A generic and open source machine emulator and virtualizer";
>      license = licenses.gpl2Plus;
> +    mainProgram = "qemu-kvm";

I don't think you need to bother. This `qemu-kvm` wrapper seems smart enough that if `kvm` is not available it will not use it.
