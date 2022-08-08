From: "phfroidmont" <phfroidmont@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/patroni: init
Date: Mon, 08 Aug 2022 07:28:25 +0000
Message-ID: <185039.rc939908040@nixpkgs.nixlore.dev>
In-Reply-To: <185039.rc939670696@nixpkgs.nixlore.dev>
References: <185039@nixpkgs.nixlore.dev> <185039.rc939670696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185039#discussion_r939908040
X-GitHub-Login: phfroidmont
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/cluster/patroni/default.nix b/nixos/modules/services/cluster/patroni/default.nix
> @@ -0,0 +1,277 @@
> [...]
> +        data_dir = "${cfg.dataDir}/raft";
> +        self_addr = "${cfg.nodeIp}:5010";
> +        partner_addrs = map (ip: ip + ":5010") cfg.otherNodesIps;
> +      };
> +
> +      postgresql = {
> +        listen = "${cfg.nodeIp}:${toString(cfg.postgresqlPort)}";
> +        connect_address = "${cfg.nodeIp}:${toString(cfg.postgresqlPort)}";

My muscle memory is not trained to Nix :smile:
