From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixos/stratis: initrd support for stratis root volumes
Date: Wed, 03 May 2023 23:40:19 +0000
Message-ID: <229767.rc1184403325@nixpkgs.nixlore.dev>
In-Reply-To: <229767.patch.765349d3450b@nixpkgs.nixlore.dev>
References: <229767@nixpkgs.nixlore.dev> <229767.patch.765349d3450b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229767#discussion_r1184403325
X-GitHub-Login: ElvishJerricco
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

Shouldn't have `plymouth-start.service` in here if plymouth isn't actually required.

What is `stratis-clevis-setup.service`?
