From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] nixos/fossil-server: init
Date: Sat, 31 Oct 2020 12:25:49 +0000
Message-ID: <102221.rc515492117@nixpkgs.nixlore.dev>
In-Reply-To: <102221.patch.27982e56ca99@nixpkgs.nixlore.dev>
References: <102221@nixpkgs.nixlore.dev> <102221.patch.27982e56ca99@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102221#discussion_r515492117
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/development/fossil-server.nix b/nixos/modules/services/development/fossil-server.nix
> @@ -0,0 +1,146 @@
> [...]
> +  };
> +
> +  ###### implementation
> +
> +  config = mkIf cfg.enable {
> +
> +    networking.firewall.allowedTCPPorts = [ cfg.port ];
> +    systemd.services.fossil = {

There isn't any real need to run this as `root`. Maybe `DynamicUser` would be a good choice instead.
