From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixos/stratis: initrd support for stratis root volumes
Date: Wed, 03 May 2023 23:45:53 +0000
Message-ID: <229767.rc1184405636@nixpkgs.nixlore.dev>
In-Reply-To: <229767.patch.765349d3450b@nixpkgs.nixlore.dev>
References: <229767@nixpkgs.nixlore.dev> <229767.patch.765349d3450b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229767#discussion_r1184405636
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/stratisroot.nix b/nixos/modules/system/boot/stratisroot.nix
> @@ -0,0 +1,76 @@
> [...]
> +          thin_metadata_size = "${pkgs."thin-provisioning-tools"}/bin/thin_metadata_size";
> +          stratis-min = "${pkgs.stratisd}/bin/stratis-min";
> +        };
> +        services = {
> +          stratis-setup = {
> +            description = "setup for Stratis root filesystem";
> +            unitConfig.DefaultDependencies = "no";
> +            conflicts = [ "shutdown.target" ];

Should probably include `initrd-switch-root.target`, as well as putting `shutdown.target` and `initrd-switch-root.target` in the `before` clause. It's not really necessary in this case but it's good practice. Basically, it's how you ensure a unit is properly stopped before reaching `initrd-switch-root.target` or `shutdown.target`. Again, doesn't really matter here because it's a oneshot with no `ExecStop`, but it's good practice. e.g. Someone might add an override to the unit that gives it an `ExecStop` for some reason.
