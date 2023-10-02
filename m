From: "Enzime" <Enzime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darwin.linuxBuilder: Allow specifying different guest architectures
Date: Mon, 02 Oct 2023 14:01:38 +0000
Message-ID: <258502.rc1342734837@nixpkgs.nixlore.dev>
In-Reply-To: <258502.rc1342220713@nixpkgs.nixlore.dev>
References: <258502@nixpkgs.nixlore.dev> <258502.rc1342220713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258502#discussion_r1342734837
X-GitHub-Login: Enzime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/qemu-common.nix b/nixos/lib/qemu-common.nix
> @@ -40,6 +40,7 @@ rec {
>        otherHostGuestMatrix = {
>          aarch64-darwin = {
>            aarch64-linux = "${qemuPkg}/bin/qemu-system-aarch64 -machine virt,gic-version=2,accel=hvf:tcg -cpu max";
> +          x86_64-linux = "${qemuPkg}/bin/qemu-system-x86_64 -machine type=q35,accel=hvf:tcg -cpu max";

Possibly could change this to:

```suggestion
          inherit (otherHostGuestMatrix.x86_64-darwin) x86_64-linux;
```
