From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matrix-appservice-irc: 0.34.1 -> 0.35.0
Date: Tue, 13 Sep 2022 13:10:41 +0000
Message-ID: <191065.rc969607470@nixpkgs.nixlore.dev>
In-Reply-To: <191065.rc969603811@nixpkgs.nixlore.dev>
References: <191065@nixpkgs.nixlore.dev> <191065.rc969603811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191065#discussion_r969607470
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/matrix-synapse/matrix-appservice-irc/default.nix b/pkgs/servers/matrix-synapse/matrix-appservice-irc/default.nix
> @@ -7,6 +7,27 @@ let
> [...]
> +    if stdenv.hostPlatform.system == "x86_64-linux" then "linux-x64-gnu"
> +    else if stdenv.hostPlatform.system == "aarch64-linux" then "linux-arm64-gnu"
> +    else throw "matrix-sdk-crypto-nodejs: Architecture not supported";
> +
> +  matrix-sdk-crypto = let
> +    version = "0.1.0-beta.1";
> +    base = "https://github.com/matrix-org/matrix-rust-sdk/releases/download/matrix-sdk-crypto-nodejs-v${version}";
> +    platformHash =

Fair, in the end I was just copy/pasting stuff around to get it done.
