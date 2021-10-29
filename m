From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] signald: 0.13.1 -> 0.14.1 and add service
Date: Fri, 29 Oct 2021 20:45:12 +0000
Message-ID: <139472.rc739522230@nixpkgs.nixlore.dev>
In-Reply-To: <139472.patch.cb5186feead3@nixpkgs.nixlore.dev>
References: <139472@nixpkgs.nixlore.dev> <139472.patch.cb5186feead3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139472#discussion_r739522230
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/signald/default.nix b/pkgs/applications/networking/instant-messengers/signald/default.nix
> @@ -45,11 +41,17 @@ let
> [...]
>      outputHashAlgo = "sha256";
>      outputHashMode = "recursive";
> -    outputHash = "0w8ixp1l0ch1jc2dqzxdx3ljlh17hpgns2ba7qvj43nr4prl71l7";
> +    # Downloaded jars differ by platform
> +    outputHash = {
> +      x86_64-linux = "/gJFoT+vvdSWr33oI44XiZXlFfyUjtRVB1M6CMzSztM=";
> +      aarch64-linux = "v71stMWBbNALasfGAHvsVTBaDOZfpKK3sQrjNJ6FG1A=";
> +    }.${stdenv.system} or (throw "Unsupported platform");

We should restrict `meta.platforms` accordingly.
