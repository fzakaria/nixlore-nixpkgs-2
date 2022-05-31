From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lokinet: init at 0.9.9
Date: Tue, 31 May 2022 14:31:15 +0000
Message-ID: <175335.rc885716661@nixpkgs.nixlore.dev>
In-Reply-To: <175335.patch.69e1e00ebbdf@nixpkgs.nixlore.dev>
References: <175335@nixpkgs.nixlore.dev> <175335.patch.69e1e00ebbdf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175335#discussion_r885716661
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/lokinet.nix b/nixos/modules/services/networking/lokinet.nix
> @@ -0,0 +1,144 @@
> [...]
> +    networking.resolvconf.extraConfig = mkIf cfg.useLocally ''
> +      name_servers="${cfg.settings.dns.bind}"
> +    '';
> +
> +    systemd.services.lokinet = {
> +      description = "Lokinet";
> +      after = [ "network-online.target" ];
> +      wants = [ "network-online.target" ];

FYI this does not guarantee network connectivity.

Also we want to add network.target here.
