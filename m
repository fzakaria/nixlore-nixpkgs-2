From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] logrotate service enhancements
Date: Fri, 11 Feb 2022 11:24:46 +0000
Message-ID: <159187.rc804563895@nixpkgs.nixlore.dev>
In-Reply-To: <159187.patch.c132bfaa19ea@nixpkgs.nixlore.dev>
References: <159187@nixpkgs.nixlore.dev> <159187.patch.c132bfaa19ea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159187#discussion_r804563895
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/logging/logrotate.nix b/nixos/modules/services/logging/logrotate.nix
> @@ -112,7 +111,10 @@ in
>  
>    options = {
>      services.logrotate = {
> -      enable = mkEnableOption "the logrotate systemd service";
> +      enable = mkEnableOption "the logrotate systemd service" // {

What about removing the option entirely? Users can do `services.logrotate.paths = lib.mkForce []` if they don't want rotation
