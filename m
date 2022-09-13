From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matrix-appservice-irc: 0.34.1 -> 0.35.0
Date: Tue, 13 Sep 2022 13:31:36 +0000
Message-ID: <191065.rc969633096@nixpkgs.nixlore.dev>
In-Reply-To: <191065.patch.24d15603add3@nixpkgs.nixlore.dev>
References: <191065@nixpkgs.nixlore.dev> <191065.patch.24d15603add3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191065#discussion_r969633096
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/matrix-synapse/matrix-appservice-irc/default.nix b/pkgs/servers/matrix-synapse/matrix-appservice-irc/default.nix
> @@ -7,6 +7,26 @@ let
> [...]
>    srcInfo = lib.importJSON ./src.json;
> +
> +  # TODO: package matrix-rust-sdk and use that instead of fetching & patching binaries
> +  platformMap = {
> +    "x86_64-linux" = "linux-x64-gnu";
> +    "aarch64-linux" = "linux-arm64-gnu";
> +  };
> +  platform = platformMap.${stdenv.hostPlatform.system};

```suggestion
  platform = platformMap.${stdenv.hostPlatform.system} or (throw "Unsupported platform ${stdenv.hostPlatform.system});
```
