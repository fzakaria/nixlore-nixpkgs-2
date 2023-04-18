From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ivpn{,-service}: 3.10.0 -> 3.10.15, init ivpn module
Date: Tue, 18 Apr 2023 15:10:13 +0000
Message-ID: <226514.rc1170186062@nixpkgs.nixlore.dev>
In-Reply-To: <226514.patch.706060e47d08@nixpkgs.nixlore.dev>
References: <226514@nixpkgs.nixlore.dev> <226514.patch.706060e47d08@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226514#discussion_r1170186062
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/ivpn.nix b/nixos/modules/services/networking/ivpn.nix
> @@ -0,0 +1,51 @@
> [...]
> +    systemd.services.ivpn-service = {
> +      description = "iVPN daemon";
> +      wantedBy = [ "multi-user.target" ];
> +      wants = [ "network.target" ];
> +      after = [
> +        "network-online.target"
> +        "NetworkManager.service"
> +        "systemd-resolved.service"

Does this work if network manager or resolved are disabled?
