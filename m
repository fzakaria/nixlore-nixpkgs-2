From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/openvpn3: Add support for systemd-resolved
Date: Thu, 12 Oct 2023 22:14:01 +0000
Message-ID: <242371.rc1357497297@nixpkgs.nixlore.dev>
In-Reply-To: <242371.rc1357293395@nixpkgs.nixlore.dev>
References: <242371@nixpkgs.nixlore.dev> <242371.rc1357293395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242371#discussion_r1357497297
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/openvpn3.nix b/nixos/modules/programs/openvpn3.nix
> @@ -8,11 +8,21 @@ in
> [...]
>    options.programs.openvpn3 = {
>      enable = mkEnableOption (lib.mdDoc "the openvpn3 client");
> +    package = mkOption {
> +      type = types.package;
> +      default = pkgs.openvpn3.override {
> +        enableSystemdResolved = config.services.resolved.enable;
> +      };
> +      defaultText = literalExpression "pkgs.openvpn3";

Oh, fair point. Fixed!

(marking this resolved, feel free to reopen if there's more to do here)
