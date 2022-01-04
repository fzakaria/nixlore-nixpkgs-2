From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu: should only warn about KVM on Linux
Date: Tue, 04 Jan 2022 17:24:52 +0000
Message-ID: <148305.rc778258797@nixpkgs.nixlore.dev>
In-Reply-To: <148305.patch.0369a7388fa2@nixpkgs.nixlore.dev>
References: <148305@nixpkgs.nixlore.dev> <148305.patch.0369a7388fa2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148305#discussion_r778258797
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/qemu/default.nix b/pkgs/applications/virtualization/qemu/default.nix
> @@ -242,13 +242,20 @@ stdenv.mkDerivation rec {
> [...]
> +  in (if stdenv.isLinux then copyKvmWarningsPathToOutput else "") + ''
>      if [ -x $out/bin/qemu-system-${stdenv.hostPlatform.qemuArch} ]; then
>        makeWrapper $out/bin/qemu-system-${stdenv.hostPlatform.qemuArch} \
> -                  $out/bin/qemu-kvm \
> -                  --run $out/libexec/emit-kvm-warnings \
> -                  --add-flags "\$([ -r /dev/kvm -a -w /dev/kvm ] && echo -enable-kvm)"
> +                  $out/bin/qemu-kvm ${
> +                  if stdenv.isLinux then addKvmWarningsToWrapper else ""}

We have a helper for this:

```nix
lib.optionalString stdenv.isLinux addKvmWarningsToWrapper
```
