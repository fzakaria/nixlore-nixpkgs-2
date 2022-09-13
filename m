From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matrix-appservice-irc: 0.34.1 -> 0.35.0
Date: Tue, 13 Sep 2022 13:31:51 +0000
Message-ID: <191065.rc969633356@nixpkgs.nixlore.dev>
In-Reply-To: <191065.patch.24d15603add3@nixpkgs.nixlore.dev>
References: <191065@nixpkgs.nixlore.dev> <191065.patch.24d15603add3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191065#discussion_r969633356
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/matrix-synapse/matrix-appservice-irc/default.nix b/pkgs/servers/matrix-synapse/matrix-appservice-irc/default.nix
> @@ -7,6 +7,26 @@ let
> [...]
> +    platformHash = {
> +      "x86_64-linux" = "sha256-a6FX+KhHooipIMsJ7Fl7gmUBt8WbTUgT6sXN4N3NXRk=";
> +      "aarch64-linux" = "sha256-jvr6gMTQ4aAk5x0iXpA28ADdaCgDpvOjmogd52Z6bIY=";
> +    };
> +  in
> +    fetchurl {
> +      url = "${base}/matrix-sdk-crypto.${platform}.node";
> +      hash = platformHash.${stdenv.hostPlatform.system};

```suggestion
      hash = platformHash.${stdenv.hostPlatform.system} or (throw "Unsupported platform ${stdenv.hostPlatform.system});
```
