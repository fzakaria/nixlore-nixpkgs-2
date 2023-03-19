From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nginx: first-class PROXY protocol support
Date: Sun, 19 Mar 2023 20:39:40 +0000
Message-ID: <213510.rc1141465253@nixpkgs.nixlore.dev>
In-Reply-To: <213510.rc1141459176@nixpkgs.nixlore.dev>
References: <213510@nixpkgs.nixlore.dev> <213510.rc1141459176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213510#discussion_r1141465253
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/nginx/default.nix b/nixos/modules/services/web-servers/nginx/default.nix
> @@ -499,13 +519,31 @@ in
> [...]
> +      defaultListen = mkOption {
> +        type = with types; listOf (submodule { options = {
> +         addr = mkOption { type = str;  description = lib.mdDoc "IP address.";  };
> +         port = mkOption { type = nullOr port;  description = lib.mdDoc "Port number."; default = null; };
> +         ssl  = mkOption { type = nullOr bool; description = lib.mdDoc "Enable SSL."; default = null; };
> +         proxyProtocol = mkOption { type = nullOr bool; description = lib.mdDoc "Enable PROXY protocol."; default = null; };
> +         extraParameters = mkOption { type = nullOr (listOf str); description = lib.mdDoc "Extra parameters of this listen directive."; default = null; example = [ "backlog=1024" "deferred" ]; };
> +        }; });

`ssl = null;` means that you allow whatever makes sense at generation time.
whereas `ssl = false;` no SSL no matter what or `ssl = true;` SSL only

For `proxyProtocol`, it could indeed makes sense to have it as a boolean defaulting to false. Checking if this is possible.
