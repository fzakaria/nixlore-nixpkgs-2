From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/go-neb: init
Date: Tue, 02 Jun 2020 00:20:42 +0000
Message-ID: <89327.rc433555509@nixpkgs.nixlore.dev>
In-Reply-To: <89327.patch.642e9916c6f7@nixpkgs.nixlore.dev>
References: <89327@nixpkgs.nixlore.dev> <89327.patch.642e9916c6f7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89327#discussion_r433555509
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/go-neb.nix b/nixos/modules/services/networking/go-neb.nix
> @@ -0,0 +1,53 @@
> [...]
> +
> +  config = mkIf cfg.enable {
> +    systemd.services.go-neb = {
> +      description = "Extensible matrix bot written in Go";
> +      after = [ "network.target" ];
> +      wantedBy = [ "multi-user.target" ];
> +      environment = {
> +        BASE_URL = "${cfg.baseUrl}";

Quotes no longer required here.
