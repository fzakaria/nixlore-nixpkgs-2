From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nginx: first-class PROXY protocol support
Date: Tue, 31 Jan 2023 14:43:30 +0000
Message-ID: <213510.rc1092033109@nixpkgs.nixlore.dev>
In-Reply-To: <213510.rc1090686331@nixpkgs.nixlore.dev>
References: <213510@nixpkgs.nixlore.dev> <213510.rc1090686331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213510#discussion_r1092033109
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/nginx/vhost-options.nix b/nixos/modules/services/web-servers/nginx/vhost-options.nix
> @@ -27,12 +27,7 @@ with lib;
> [...]
>      listen = mkOption {
> -      type = with types; listOf (submodule { options = {
> -        addr = mkOption { type = str;  description = lib.mdDoc "IP address.";  };
> -        port = mkOption { type = port;  description = lib.mdDoc "Port number."; default = 80; };
> -        ssl  = mkOption { type = bool; description = lib.mdDoc "Enable SSL.";  default = false; };
> -        extraParameters = mkOption { type = listOf str; description = lib.mdDoc "Extra parameters of this listen directive."; default = []; example = [ "backlog=1024" "deferred" ]; };
> -      }; });
> +      type = with types; listOf (submodule (import ./listen-options.nix { inherit lib; }));

Yes, no problem.
