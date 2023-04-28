From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/lib/make-disk-image: do not compile a full arch QEMU to convert images
Date: Fri, 28 Apr 2023 21:56:26 +0000
Message-ID: <228801.rc1180844893@nixpkgs.nixlore.dev>
In-Reply-To: <228801.patch.f9d741912f30@nixpkgs.nixlore.dev>
References: <228801@nixpkgs.nixlore.dev> <228801.patch.f9d741912f30@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228801#discussion_r1180844893
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/systemd-repart.nix b/nixos/tests/systemd-repart.nix
> @@ -21,7 +21,7 @@ let
>      shutil.copyfile("${machine.system.build.diskImage}/nixos.img", tmp_disk_image.name)
>  
>      subprocess.run([
> -      "${pkgs.qemu}/bin/qemu-img",
> +      "${pkgs.qemu_kvm}/bin/qemu-img",

Tests aren't actually run with `qemu_kvm`, they're run with the value of the `qemu.package` option, which defaults to `qemu_test`.
