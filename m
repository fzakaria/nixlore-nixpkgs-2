From: "mschwaig" <mschwaig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] qemu, runInLinuxVM: fix KVM availability check
Date: Thu, 25 Nov 2021 00:08:40 +0000
Message-ID: <125948.rc756490435@nixpkgs.nixlore.dev>
In-Reply-To: <125948.rc755328203@nixpkgs.nixlore.dev>
References: <125948@nixpkgs.nixlore.dev> <125948.rc755328203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125948#discussion_r756490435
X-GitHub-Login: mschwaig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/qemu/default.nix b/pkgs/applications/virtualization/qemu/default.nix
> @@ -222,7 +237,8 @@ stdenv.mkDerivation rec {
>      if [ -x $out/bin/qemu-system-${stdenv.hostPlatform.qemuArch} ]; then
>        makeWrapper $out/bin/qemu-system-${stdenv.hostPlatform.qemuArch} \
>                    $out/bin/qemu-kvm \
> -                  --add-flags "\$([ -e /dev/kvm ] && echo -enable-kvm)"
> +                  --run ${emit-kvm-warnings}/bin/emit-kvm-warnings \

done in 88899a82dac3c78805b28c490259f1a4c3dc82f8
