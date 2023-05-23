From: "mberndt123" <mberndt123@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixos/stratis: initrd support for stratis root volumes
Date: Tue, 23 May 2023 13:02:27 +0000
Message-ID: <229767.rc1202291032@nixpkgs.nixlore.dev>
In-Reply-To: <229767.rc1200834016@nixpkgs.nixlore.dev>
References: <229767@nixpkgs.nixlore.dev> <229767.rc1200834016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229767#discussion_r1202291032
X-GitHub-Login: mberndt123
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

No particular reason, I just modeled it after this:
https://github.com/stratis-storage/stratisd/blob/7d0125be75a68d25329a6e72db4b581fadee536b/src/bin/generators/stratis_setup_generator.rs#L44
I can change it to `replace-irreversibly` if you want.
