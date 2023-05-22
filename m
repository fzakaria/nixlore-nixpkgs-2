From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixos/stratis: initrd support for stratis root volumes
Date: Mon, 22 May 2023 17:41:27 +0000
Message-ID: <229767.rc1200834016@nixpkgs.nixlore.dev>
In-Reply-To: <229767.patch.765349d3450b@nixpkgs.nixlore.dev>
References: <229767@nixpkgs.nixlore.dev> <229767.patch.765349d3450b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229767#discussion_r1200834016
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/stratisroot.nix b/nixos/modules/system/boot/stratisroot.nix
> @@ -0,0 +1,64 @@
> [...]
> +            mountPoint: fileSystem: {
> +              name = "stratis-setup-${fileSystem.stratis.poolUuid}";
> +              value = {
> +                description = "setup for Stratis root filesystem";
> +                unitConfig.DefaultDependencies = "no";
> +                conflicts = [ "shutdown.target" "initrd-switch-root.target" ];
> +                onFailure = [ "emergency.target" ];
> +                unitConfig.OnFailureJobMode = "isolate";

Why `isolate`? Seems like the upstream units all use `replace-irreversibly`.
