From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libcuda.so: driver mismatch on nixos-rebuild switch
Date: Thu, 14 Sep 2023 19:38:26 +0000
Message-ID: <255070.c1720035168@nixpkgs.nixlore.dev>
In-Reply-To: <255070@nixpkgs.nixlore.dev>
References: <255070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/255070#issuecomment-1720035168
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've actually been looking for a solution to the "update-causes-version-mismatch" to make it possible to backport nvidia driver updates.

What I've been considering is a variant of the `/etc/static` link dance in combination with tmpfiles rules to link the active userspace library to the loaded kernel module.

Like this:
```console
/run/opengl-driver/lib/libcuda.so.1 -> /run/nvidia/current/lib/libcuda.so.1
/run/nvidia/current -> /run/nvidia/<version>
/run/nvidia/<version> -> /nix/store/nvidia-x11-<version>-<hash>
```
What this will require is:
1. A way to rewrite symlinks to a different base path to turn `/nix/store/nvidia-x11-<version>-<hash>` into `/run/nvidia/current`. This mirrored derivation then gets added to `hardware.opengl.extraPackages`
2. tmpfiles rules that set up the `/run/nvidia` symlinks for both the version and current at boot. This can be expanded to a udev rule to support runtime upgrades of the nvidia driver.
3. A way to link the current `/run/nvidia/current` symlink into a gc root so it doesn't get garbage collected.

Note that `/run/nvidia` is a placeholder and could probably use a more unique nix-specific name.
