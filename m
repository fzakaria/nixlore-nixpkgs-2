From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/pounce: init module
Date: Sun, 13 Mar 2022 12:42:43 +0000
Message-ID: <163862.rc825442800@nixpkgs.nixlore.dev>
In-Reply-To: <163862.rc825322355@nixpkgs.nixlore.dev>
References: <163862@nixpkgs.nixlore.dev> <163862.rc825322355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163862#discussion_r825442800
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/pounce.nix b/nixos/modules/services/networking/pounce.nix
> @@ -0,0 +1,224 @@
> [...]
> +      after = [ "network-online.target" ];
> +      wantedBy  = [ "multi-user.target" ];
> +      serviceConfig = {
> +        User = cfg.user;
> +        Group = cfg.group;
> +        ExecStart = "${pkgs.pounce}/bin/pounce ${configFile}";
> +        Restart = "always";
> +        RuntimeDirectory = "pounce";

I don't understand... these 2 directories (`cfg.dataDir` and `RuntimeDirectory`) appear to be entirely unrelated.
