From: "illustris" <illustris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/druid: init module and package
Date: Fri, 17 Mar 2023 06:24:05 +0000
Message-ID: <219942.rc1139818015@nixpkgs.nixlore.dev>
In-Reply-To: <219942.r1345332310@nixpkgs.nixlore.dev>
References: <219942@nixpkgs.nixlore.dev> <219942.r1345332310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219942#discussion_r1139818015
X-GitHub-Login: illustris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/druid/with_hdfs.nix b/nixos/tests/druid/with_hdfs.nix
> @@ -0,0 +1,277 @@
> [...]
> +overlord.wait_for_open_port(8090)
> +historical.wait_for_open_port(8083)
> +mm.wait_for_open_port(8091)
> +
> +
> +
> +coordinator.succeed("curl -X 'POST' -H 'Content-Type:application/json' -d @${pkgs.druid}/quickstart/tutorial/wikipedia-index.json http://localhost:9091/druid/indexer/v1/task")
> +coordinator.wait_until_succeeds("curl http://coordinator:9091/druid/coordinator/v1/metadata/datasources | grep  'wikipedia'")

Can you run the curl from a different node to verify it works over the network?
