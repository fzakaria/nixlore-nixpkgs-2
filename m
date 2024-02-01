From: "jvanbruegge" <jvanbruegge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/netbird-server: init module
Date: Thu, 01 Feb 2024 14:52:53 +0000
Message-ID: <247118.rc1474609665@nixpkgs.nixlore.dev>
In-Reply-To: <247118@nixpkgs.nixlore.dev>
References: <247118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247118#discussion_r1474609665
X-GitHub-Login: jvanbruegge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/netbird-server.nix b/nixos/modules/services/networking/netbird-server.nix
> @@ -0,0 +1,529 @@
> [...]
> +      systemd.services.netbird-setup = {
> +        wantedBy = [ "netbird-management.service" "netbird-signal.service" "multi-user.target" ];
> +        serviceConfig = {
> +          Type = "oneshot";
> +          RuntimeDirectory = "netbird-mgmt";
> +          StateDirectory = "netbird-mgmt";
> +          WorkingDirectory = stateDir;
> +          EnvironmentFile = [ settingsFile ];

Additionally there could be a user defined secrets file here. Is a bit more convenient to have all the variables in one file
