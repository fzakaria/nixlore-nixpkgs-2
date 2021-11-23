From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] qemu, runInLinuxVM: fix KVM availability check
Date: Tue, 23 Nov 2021 16:53:38 +0000
Message-ID: <125948.rc755330772@nixpkgs.nixlore.dev>
In-Reply-To: <125948.patch.abbe8cbc4843@nixpkgs.nixlore.dev>
References: <125948@nixpkgs.nixlore.dev> <125948.patch.abbe8cbc4843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125948#discussion_r755330772
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/qemu-common.nix b/nixos/lib/qemu-common.nix
> @@ -22,7 +22,7 @@ rec {
>          else throw "Unknown QEMU serial device for system '${pkgs.stdenv.hostPlatform.system}'";
>  
>    qemuBinary = qemuPkg: {
> -    x86_64-linux = "${qemuPkg}/bin/qemu-kvm -cpu max";
> +    x86_64-linux = "${qemuPkg}/bin/qemu-kvm -cpu qemu";

I assume this is the same as `qemu64`?  If so, it's the default, so we could just omit the `-cpu`.
