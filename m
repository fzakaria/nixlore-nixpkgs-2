From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nginx: first-class PROXY protocol support
Date: Wed, 24 May 2023 15:26:35 +0000
Message-ID: <213510.rc1204389229@nixpkgs.nixlore.dev>
In-Reply-To: <213510.rc1204372708@nixpkgs.nixlore.dev>
References: <213510@nixpkgs.nixlore.dev> <213510.rc1204372708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213510#discussion_r1204389229
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/nginx/default.nix b/nixos/modules/services/web-servers/nginx/default.nix
> @@ -534,13 +552,53 @@ in
> [...]
> +              type = nullOr bool;
> +              default = null;
> +              description = lib.mdDoc "Enable SSL.";
> +            };
> +            proxyProtocol = mkOption {
> +              type = bool;
> +              description = lib.mdDoc "Enable PROXY protocol.";
> +              default = false;

`ssl` is a tristate:
- `false`: no SSL
- `true`: SSL-only
- `null`: pick the right choice according to the rest of options

`proxyProtocol` isn't really a tristate, is it?
