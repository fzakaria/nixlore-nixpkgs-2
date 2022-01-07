From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/teleport: init + tests
Date: Fri, 07 Jan 2022 13:57:09 +0000
Message-ID: <153825.rc780278093@nixpkgs.nixlore.dev>
In-Reply-To: <153825.rc780277561@nixpkgs.nixlore.dev>
References: <153825@nixpkgs.nixlore.dev> <153825.rc780277561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153825#discussion_r780278093
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/teleport.nix b/nixos/modules/services/networking/teleport.nix
> @@ -0,0 +1,95 @@
> [...]
> +
> +    };
> +  };
> +
> +  config = mkIf config.services.teleport.enable {
> +    environment.systemPackages = [ pkgs.teleport ];
> +
> +    systemd.services.teleport = {

Hmm... or maybe [it does](https://github.com/gravitational/teleport/blob/740d184d1cfc69ae2e96c50ee738b13884fb232b/examples/systemd/fips/teleport.service)... :thinking:
