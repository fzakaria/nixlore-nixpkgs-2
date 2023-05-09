From: "bbjubjub2494" <bbjubjub2494@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] chia: 1.7.0 -> 1.8.1
Date: Tue, 09 May 2023 21:28:23 +0000
Message-ID: <229854.rc1189151397@nixpkgs.nixlore.dev>
In-Reply-To: <229854.rc1189059795@nixpkgs.nixlore.dev>
References: <229854@nixpkgs.nixlore.dev> <229854.rc1189059795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229854#discussion_r1189151397
X-GitHub-Login: bbjubjub2494
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/chia/default.nix b/pkgs/applications/blockchains/chia/default.nix
> @@ -34,7 +34,9 @@ let chia = python3Packages.buildPythonApplication rec {
>      aiofiles
>      aiohttp
>      aiosqlite
> +    anyio
>      bitstring
> +    boto3

Good question, it appears like AWS can be used [inside Chia DataLayer,](https://github.com/Chia-Network/chia-blockchain/blob/b90d91d46b2029eea4b672b77ab7e9c413d8062d/chia/data_layer/s3_plugin_service.py) which is a method where you store the root of a Merkle tree on-chain for integrity and share the data through more traditional means.
