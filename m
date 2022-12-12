From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/openvpn: restart client after suspend
Date: Mon, 12 Dec 2022 13:06:52 +0000
Message-ID: <204390.rc1045806517@nixpkgs.nixlore.dev>
In-Reply-To: <204390.patch.8399ff1e345f@nixpkgs.nixlore.dev>
References: <204390@nixpkgs.nixlore.dev> <204390.patch.8399ff1e345f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204390#discussion_r1045806517
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/openvpn.nix b/nixos/modules/services/networking/openvpn.nix
> @@ -70,6 +71,17 @@ let
> [...]
> +  restartService =
> +    if (cfg.restartAfterSleep) then {
> +      openvpn-restart =
> +        {
> +          wantedBy = [ "sleep.target" ];
> +          path = [ pkgs.procps ];
> +          script = "pkill --signal SIGHUP --exact openvpn";
> +          description = "Restart OpenVPN client after sleep";

This is not quite correct. We tell OpenVPN to restart itself after sleep, not actively restarting it.
