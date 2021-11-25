From: "mschwaig" <mschwaig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] qemu, runInLinuxVM: fix KVM availability check
Date: Thu, 25 Nov 2021 00:10:31 +0000
Message-ID: <125948.rc756490895@nixpkgs.nixlore.dev>
In-Reply-To: <125948.rc755330772@nixpkgs.nixlore.dev>
References: <125948@nixpkgs.nixlore.dev> <125948.rc755330772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125948#discussion_r756490895
X-GitHub-Login: mschwaig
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

I changed it to `qemu64`, I did not want to omit it. 3baacbf30f6b81af2b5bd3341da157093c0ba299
