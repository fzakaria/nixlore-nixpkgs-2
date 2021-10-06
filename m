From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_nixos/networkmanager:_make_basePackages_configu?= =?utf-8?q?rable,_rename_packages=E2=80=A6?=
Date: Wed, 06 Oct 2021 06:09:15 +0000
Message-ID: <140666.rc722913294@nixpkgs.nixlore.dev>
In-Reply-To: <140666.rc722796457@nixpkgs.nixlore.dev>
References: <140666@nixpkgs.nixlore.dev> <140666.rc722796457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140666#discussion_r722913294
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/networkmanager.nix b/nixos/modules/services/networking/networkmanager.nix
> @@ -227,13 +215,30 @@ in {
> [...]
> +          networkmanager-sstp
> +        ];
> +        description = ''
> +          Basic packages of networkmanager, can be set to have a more minimal networkmanager.
> +        '';
> +      };
> +
> +     extraPackages = mkOption {

just for backwards compatibility. so people don't get missing packages if they don't change anything. the old packages option was really an extraPackages option and if we set a value here, it will override the default list.
