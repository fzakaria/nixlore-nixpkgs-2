From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] logrotate service enhancements
Date: Fri, 11 Feb 2022 11:41:40 +0000
Message-ID: <159187.rc804574344@nixpkgs.nixlore.dev>
In-Reply-To: <159187.rc804563895@nixpkgs.nixlore.dev>
References: <159187@nixpkgs.nixlore.dev> <159187.rc804563895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159187#discussion_r804574344
X-GitHub-Login: martinetd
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

having `services.logrotate.enable` as false here means the systemd service and timer are not defined. We could get rid of the option and just base the check in the implementation on `services.logrotate.paths` but I think it makes sense to keep the enable toggle as it's fairly standard for nixos, so someone who doesn't want logrotate doesn't have to look for how that would be done.

(also I forgot about it but this likely deserves a note in the release notes, I'll add one tomorrow)
