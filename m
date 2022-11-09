From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python310Packages.aiohttp: 3.8.1 -> 3.8.3
Date: Wed, 09 Nov 2022 08:00:23 +0000
Message-ID: <200340.rc1017562311@nixpkgs.nixlore.dev>
In-Reply-To: <200340.patch.41b4865186d5@nixpkgs.nixlore.dev>
References: <200340@nixpkgs.nixlore.dev> <200340.patch.41b4865186d5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200340#discussion_r1017562311
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/default.nix b/pkgs/servers/home-assistant/default.nix
> @@ -31,6 +31,14 @@ let
> [...]
>      (self: super: {
> +      aiohttp = super.aiohttp.overridePythonAttrs (old: rec {
> +        version = "3.8.1";
> +        src = old.src.override {
> +          inherit version;
> +          sha256 = "fc5471e1a54de15ef71c1bc6ebe80d4dc681ea600e68bfd1cbce40427f0b7578";
> +        };
> +      });

Actual breakage or just a strict version pin? There is `relaxedConstraints` for the latter.
