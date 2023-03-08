From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/networkd-dispatcher: add rules option
Date: Wed, 08 Mar 2023 22:47:03 +0000
Message-ID: <218633.rc1130160001@nixpkgs.nixlore.dev>
In-Reply-To: <218633.patch.26e14e57af34@nixpkgs.nixlore.dev>
References: <218633@nixpkgs.nixlore.dev> <218633.patch.26e14e57af34@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218633#discussion_r1130160001
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/networkd-dispatcher.nix b/nixos/modules/services/networking/networkd-dispatcher.nix
> @@ -14,14 +17,49 @@ in {
> [...]
> +              onState = ["routable" "off"];
> +              script = '''
> +                #!''${pkgs.runtimeShell}
> +                if [[ $IFACE == "wlan0" && $AdministrativeState == "configured" ]]; then
> +                  echo "Restarting Tor ..."
> +                  systemctl restart tor
> +                fi
> +                exit 0

I don't think it is a good idea to always exit with 0
