From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openvscode-server: add NixOS module and tests
Date: Mon, 15 May 2023 19:34:28 +0000
Message-ID: <231435.rc1194283845@nixpkgs.nixlore.dev>
In-Reply-To: <231435.patch.1d37fe1526f1@nixpkgs.nixlore.dev>
References: <231435@nixpkgs.nixlore.dev> <231435.patch.1d37fe1526f1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231435#discussion_r1194283845
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/openvscode-server.nix b/nixos/modules/services/web-apps/openvscode-server.nix
> @@ -0,0 +1,210 @@
> [...]
> +      description = "OpenVSCode server";
> +      wantedBy = [ "multi-user.target" ];
> +      after = [ "network-online.target" ];
> +      path = cfg.extraPackages;
> +      environment = cfg.extraEnvironment;
> +      serviceConfig = {
> +        ExecStart = ''
> +          ${cfg.package}/bin/openvscode-server \

Maybe use lib.getExe
