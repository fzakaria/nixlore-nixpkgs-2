From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gobgpd: init at 2.26.0
Date: Wed, 07 Apr 2021 00:27:24 +0000
Message-ID: <111316.rc608261365@nixpkgs.nixlore.dev>
In-Reply-To: <111316.rc608260735@nixpkgs.nixlore.dev>
References: <111316@nixpkgs.nixlore.dev> <111316.rc608260735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111316#discussion_r608261365
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/gobgpd.nix b/nixos/modules/services/networking/gobgpd.nix
> @@ -0,0 +1,64 @@
> [...]
> +      after = [ "network.target" ];
> +      description = "GoBGP Routing Daemon";
> +      serviceConfig = {
> +        Type = "notify";
> +        ExecStartPre = "${pkgs.gobgpd}/bin/gobgpd -f ${confFile} -d";
> +        ExecStart = "${pkgs.gobgpd}/bin/gobgpd -f ${confFile} --sdnotify";
> +        ExecReload = "${pkgs.gobgpd}/bin/gobgpd -r";
> +        DynamicUser = true;

https://github.com/osrg/gobgp/blob/43da41ae63da75c9b38f5c4d9920af804b1e8d62/tools/contrib/centos/gobgpd.service 🤷‍♂️
