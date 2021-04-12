From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/trafficserver: init
Date: Mon, 12 Apr 2021 02:22:22 +0000
Message-ID: <119172.rc611290837@nixpkgs.nixlore.dev>
In-Reply-To: <119172.patch.28e608f84b99@nixpkgs.nixlore.dev>
References: <119172@nixpkgs.nixlore.dev> <119172.patch.28e608f84b99@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119172#discussion_r611290837
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/trafficserver.nix b/nixos/modules/services/web-servers/trafficserver.nix
> @@ -0,0 +1,317 @@
> [...]
> +      serviceConfig = {
> +        ExecStopPost = "";
> +        PIDFile = "/run/trafficserver/manager.lock";
> +      };
> +      wantedBy = [ "multi-user.target" ];
> +    };
> +
> +    systemd.tmpfiles.rules = [

Can we please use `StateDirectory` and friends *if* possible?
