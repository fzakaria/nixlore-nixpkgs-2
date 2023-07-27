From: "Kranzes" <Kranzes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tailscale: add authKeyFile option
Date: Thu, 27 Jul 2023 22:48:40 +0000
Message-ID: <242703.rc1276895701@nixpkgs.nixlore.dev>
In-Reply-To: <242703.patch.7fc0e3334e18@nixpkgs.nixlore.dev>
References: <242703@nixpkgs.nixlore.dev> <242703.patch.7fc0e3334e18@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242703#discussion_r1276895701
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/tailscale.nix b/nixos/modules/services/networking/tailscale.nix
> @@ -82,6 +91,21 @@ in {
> [...]
> +      wantedBy = [ "multi-user.target" ];
> +      serviceConfig = {
> +        Type = "oneshot";
> +      };
> +      script = with pkgs; ''
> +        status=$(${config.systemd.package}/bin/systemctl show -P StatusText tailscaled.service)
> +        if [[ $status != Connected* ]]; then
> +          ${pkgs.tailscale}/bin/tailscale up --auth-key 'file:${cfg.authKeyFile}'

You forgot to use cfg.package, can you add it in a follow-up PR? Thanks.
