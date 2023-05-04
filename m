From: "mberndt123" <mberndt123@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixos/stratis: initrd support for stratis root volumes
Date: Thu, 04 May 2023 21:59:06 +0000
Message-ID: <229767.rc1185555479@nixpkgs.nixlore.dev>
In-Reply-To: <229767.rc1184403325@nixpkgs.nixlore.dev>
References: <229767@nixpkgs.nixlore.dev> <229767.rc1184403325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229767#discussion_r1185555479
X-GitHub-Login: mberndt123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/stratisroot.nix b/nixos/modules/system/boot/stratisroot.nix
> @@ -0,0 +1,76 @@
> [...]
> +        services = {
> +          stratis-setup = {
> +            description = "setup for Stratis root filesystem";
> +            unitConfig.DefaultDependencies = "no";
> +            conflicts = [ "shutdown.target" ];
> +            onFailure = [ "emergency.target" ];
> +            unitConfig.OnFailureJobMode = "isolate";
> +            wants = [ "stratisd-min.service" "plymouth-start.service" "stratis-clevis-setup.service" ];

For now, Plymouth is required because the stratis-rootfs-setup calls it directly.

I've removed `stratis-clevis-setup.service`.
