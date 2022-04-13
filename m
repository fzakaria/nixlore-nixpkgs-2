From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/stage-1-systemd: Implement and test hibernation
Date: Wed, 13 Apr 2022 12:12:39 +0000
Message-ID: <168477.rc849410953@nixpkgs.nixlore.dev>
In-Reply-To: <168477.patch.aeb75b3b6948@nixpkgs.nixlore.dev>
References: <168477@nixpkgs.nixlore.dev> <168477.patch.aeb75b3b6948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168477#discussion_r849410953
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/systemd/initrd.nix b/nixos/modules/system/boot/systemd/initrd.nix
> @@ -503,5 +503,8 @@ in {
>          ];
>        };
>      };
> +
> +    boot.kernelParams = lib.mkIf (config.boot.resumeDevice != []) [ "resume=${config.boot.resumeDevice}" ];

Should this be `!= ""`?
