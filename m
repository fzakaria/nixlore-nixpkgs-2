From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Make swraid optional
Date: Sun, 11 Sep 2022 21:24:22 +0000
Message-ID: <183314.rc967890149@nixpkgs.nixlore.dev>
In-Reply-To: <183314.rc960368533@nixpkgs.nixlore.dev>
References: <183314@nixpkgs.nixlore.dev> <183314.rc960368533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183314#discussion_r967890149
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/profiles/installation-device.nix b/nixos/modules/profiles/installation-device.nix
> @@ -105,6 +105,11 @@ with lib;
>          systemdStage1Network
>        ];
>  
> +    boot.initrd.services = {
> +      lvm.enable = true;
> +      swraid.enable = true;
> +    };
> +

Actually wait, isn't that a huge problem if lvm and swraid rules aren't in stage *2* by default anymore? We only want to make them optional in stage 1; stage 2 should have them and the ISO shouldn't have to enable them itself.
