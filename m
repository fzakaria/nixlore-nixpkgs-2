From: "nagy" <nagy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] playerctl: add daemon service
Date: Wed, 16 Nov 2022 15:13:29 +0000
Message-ID: <200654.rc1024138813@nixpkgs.nixlore.dev>
In-Reply-To: <200654.patch.14422223df36@nixpkgs.nixlore.dev>
References: <200654@nixpkgs.nixlore.dev> <200654.patch.14422223df36@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200654#discussion_r1024138813
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktops/playerctld.nix b/nixos/modules/services/desktops/playerctld.nix
> @@ -0,0 +1,36 @@
> [...]
> +in
> +{
> +  options.services.playerctld = {
> +
> +    enable = mkEnableOption (lib.mdDoc "Enable the playerctld daemon.");
> +
> +    package = mkPackageOption pkgs "playerctl" {
> +      default = [ "playerctl" ];

My reading of the `mkPackageOption` source code says that this should already be the default if it has the same name as above.

https://github.com/NixOS/nixpkgs/blob/ad7a8e6c27befbef28751586567027bedbcd72dc/lib/options.nix#L135
