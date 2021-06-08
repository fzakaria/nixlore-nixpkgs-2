From: "woffs" <woffs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] frr: init at 7.5.1
Date: Tue, 08 Jun 2021 13:50:12 +0000
Message-ID: <124506.rc647461233@nixpkgs.nixlore.dev>
In-Reply-To: <124506.rc646547056@nixpkgs.nixlore.dev>
References: <124506@nixpkgs.nixlore.dev> <124506.rc646547056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124506#discussion_r647461233
X-GitHub-Login: woffs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/frr.nix b/nixos/modules/services/networking/frr.nix
> @@ -0,0 +1,186 @@
> [...]
> +                {
> +                  description = "FRR Zebra routing manager";
> +                  unitConfig.Documentation = "man:zebra(8)";
> +                  after = [ "network.target" ];
> +                  preStart = ''
> +                    install -m 0755 -o frr -g frr -d /run/frr
> +
> +                    ${pkgs.iproute2}/bin/ip route flush proto zebra

I guess it removes obsolete routes from a unclean shutdown. It's inherited from the old quagga service.
