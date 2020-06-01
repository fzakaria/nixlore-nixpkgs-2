From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/go-neb: init
Date: Mon, 01 Jun 2020 23:34:57 +0000
Message-ID: <89327.rc433542906@nixpkgs.nixlore.dev>
In-Reply-To: <89327.patch.642e9916c6f7@nixpkgs.nixlore.dev>
References: <89327@nixpkgs.nixlore.dev> <89327.patch.642e9916c6f7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89327#discussion_r433542906
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/go-neb.nix b/nixos/modules/services/networking/go-neb.nix
> @@ -0,0 +1,53 @@
> [...]
> +  config = mkIf cfg.enable {
> +    systemd.services.go-neb = {
> +      description = "Extensible matrix bot written in Go";
> +      after = [ "network.target" ];
> +      wantedBy = [ "multi-user.target" ];
> +
> +      serviceConfig = {
> +        Environment = [

Bonus points for using the [systemd.services.\<name\>.environment](https://nixos.org/nixos/options.html#systemd.+services.%3Cname%3E.environment) option.
