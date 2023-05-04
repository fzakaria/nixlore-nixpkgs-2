From: "pitkling" <pitkling@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virtualisation/qemu-vm: fix unescaped bash variable in shell script
Date: Thu, 04 May 2023 15:04:48 +0000
Message-ID: <229845.rc1185160794@nixpkgs.nixlore.dev>
In-Reply-To: <229845.rc1185111832@nixpkgs.nixlore.dev>
References: <229845@nixpkgs.nixlore.dev> <229845.rc1185111832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229845#discussion_r1185160794
X-GitHub-Login: pitkling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/qemu-vm.nix b/nixos/modules/virtualisation/qemu-vm.nix
> @@ -130,7 +130,7 @@ let
>            ${concatStringsSep " \\\n" ([ "-f qcow2" ]

Would that not again lead to the `$NIX_DISK_IMAGE` shell variable being put in between single quotes and prevent shell expansion in the resulting script, similar to [this previous suggestion](https://github.com/NixOS/nixpkgs/pull/229845/commits/996db6d059cd8e6f3b5815a33816bf8ea16f42b5#r1184961872)?
