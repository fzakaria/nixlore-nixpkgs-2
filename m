From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: clickhouse does not get built by Hydra
Date: Tue, 13 Jul 2021 23:42:38 +0000
Message-ID: <130101.c879475427@nixpkgs.nixlore.dev>
In-Reply-To: <130101@nixpkgs.nixlore.dev>
References: <130101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/130101#issuecomment-879475427
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

According to Hydra, the issue is not the build itself, but fetching the source:

![image](https://user-images.githubusercontent.com/76716/125538133-91cd71a2-2cea-48be-9367-04608d2c12d5.png)

I tried building it, and I'm noticing it is fetching _Many_ Git submodules, including grpc, llvm, icu, brotli, and ... well, dozens: https://github.com/ClickHouse/ClickHouse/tree/v21.3.11.5-lts/contrib

This source directory ends up being 2120237434 bytes (2.12024 gigabytes) which is above the [2 gigabyte](https://github.com/NixOS/hydra/blob/2bb1ba22d3717f38a162e632471407f0c09923b0/src/hydra-queue-runner/hydra-queue-runner.cc#L44) maximum. Of this source result, almost all of it (1975922534 bytes) is the `contrib` directory. 

I wonder if there is a way to reduce this somehow?

Also, side note the broken attribute should be moved to meta:

https://github.com/NixOS/nixpkgs/blob/5e9429689a988bac273a98b3f85cb71d1aa15eb0/pkgs/servers/clickhouse/default.nix#L12
