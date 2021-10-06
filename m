From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_nixos/networkmanager:_make_basePackages_configu?= =?utf-8?q?rable,_rename_packages=E2=80=A6?=
Date: Wed, 06 Oct 2021 17:37:17 +0000
Message-ID: <140666.rc723533594@nixpkgs.nixlore.dev>
In-Reply-To: <140666.rc722795593@nixpkgs.nixlore.dev>
References: <140666@nixpkgs.nixlore.dev> <140666.rc722795593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140666#discussion_r723533594
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/networkmanager.nix b/nixos/modules/services/networking/networkmanager.nix
> @@ -227,13 +215,30 @@ in {
> [...]
>        };
>  
> -      packages = mkOption {
> +      basePackages = mkOption {
> +        type = types.listOf types.package;
> +        default = with pkgs; [
> +          modemmanager
> +          networkmanager

maybe someone wants to override the package? but yeah, maybe we should do it some other way, but this was the least complex way I could think about
