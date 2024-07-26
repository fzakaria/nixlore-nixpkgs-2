From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/druid: init module and package
Date: Fri, 26 Jul 2024 19:01:48 +0000
Message-ID: <219942.rc1693479117@nixpkgs.nixlore.dev>
In-Reply-To: <219942.rc1535846143@nixpkgs.nixlore.dev>
References: <219942@nixpkgs.nixlore.dev> <219942.rc1535846143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219942#discussion_r1693479117
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/cluster/druid/default.nix b/nixos/modules/services/cluster/druid/default.nix
> @@ -0,0 +1,225 @@
> [...]
> +              after = [ "network.target" ];
> +              description = "Druid ${name}";
> +              environment = {
> +                DRUID_JAVA_HOME = "${serviceOptions.jdk}";
> +              };
> +              wantedBy = [ "multi-user.target" ];
> +              inherit (serviceOptions) restartIfChanged;
> +              path = [ "${serviceOptions.jdk}" ];

@vsharathchandra could you address this comment?
