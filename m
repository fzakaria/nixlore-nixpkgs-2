From: "KoviRobi" <KoviRobi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/virtualbox-image: Make virtualbox OVA generation more generic
Date: Wed, 01 Feb 2023 11:15:09 +0000
Message-ID: <196840.rc1093084049@nixpkgs.nixlore.dev>
In-Reply-To: <196840.rc1092923402@nixpkgs.nixlore.dev>
References: <196840@nixpkgs.nixlore.dev> <196840.rc1092923402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196840#discussion_r1093084049
X-GitHub-Login: KoviRobi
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

By default it should be a no-op but this makes it so that it isn't hard-coded and for VMware you can make it be SCSI, as it doesn't support SATA, see https://github.com/Graylog2/graylog2-images/issues/211
