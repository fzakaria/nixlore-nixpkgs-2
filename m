From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/virtualbox-image: Make virtualbox OVA generation more generic
Date: Wed, 01 Feb 2023 08:51:28 +0000
Message-ID: <196840.rc1092923402@nixpkgs.nixlore.dev>
In-Reply-To: <196840.patch.b9dab4855bab@nixpkgs.nixlore.dev>
References: <196840@nixpkgs.nixlore.dev> <196840.patch.b9dab4855bab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196840#discussion_r1092923402
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/virtualbox-image.nix b/nixos/modules/virtualisation/virtualbox-image.nix
> @@ -184,11 +207,11 @@ in {
>            VBoxManage modifyvm "$vmName" \
>              --memory ${toString cfg.memorySize} \
>              ${lib.cli.toGNUCommandLineShell { } cfg.params}
> -          VBoxManage storagectl "$vmName" --name SATA --add sata --portcount 4 --bootable on --hostiocache on
> -          VBoxManage storageattach "$vmName" --storagectl SATA --port 0 --device 0 --type hdd \
> +          VBoxManage storagectl "$vmName" ${lib.cli.toGNUCommandLineShell { } cfg.storageController}
> +          VBoxManage storageattach "$vmName" --storagectl ${cfg.storageController.name} --port 0 --device 0 --type hdd \

Your commit message indicates a logical change, but this diff seems to be a functional NOP to me. What am I missing?
