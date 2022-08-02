From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Make swraid optional
Date: Tue, 02 Aug 2022 14:05:05 +0000
Message-ID: <183314.rc935639849@nixpkgs.nixlore.dev>
In-Reply-To: <183314.patch.7d2124f9e320@nixpkgs.nixlore.dev>
References: <183314@nixpkgs.nixlore.dev> <183314.patch.7d2124f9e320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183314#discussion_r935639849
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/swraid.nix b/nixos/modules/tasks/swraid.nix
> @@ -6,7 +6,7 @@ in {
>  
>    options.boot.initrd.services.swraid = {
>      enable = (lib.mkEnableOption "swraid support using mdadm") // {
> -      visible = false; # only has effect when the new stage 1 is in place
> +      default = lib.versionOlder config.system.stateVersion "22.11";

Maybe change defaultText as well? Just to make it clear.
