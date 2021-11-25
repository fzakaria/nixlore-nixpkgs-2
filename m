From: "mschwaig" <mschwaig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] qemu, runInLinuxVM: fix KVM availability check
Date: Thu, 25 Nov 2021 00:13:16 +0000
Message-ID: <125948.rc756491565@nixpkgs.nixlore.dev>
In-Reply-To: <125948.rc755325037@nixpkgs.nixlore.dev>
References: <125948@nixpkgs.nixlore.dev> <125948.rc755325037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125948#discussion_r756491565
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
> +                  --add-flags "\$([ -r /dev/kvm ] && [ -w /dev/kvm ] && echo -enable-kvm)"

Done in d033935ab6fd850160e31a1db822486f39650210
