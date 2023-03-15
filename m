From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos/matrix-synapse: Allow passing extras, discover extras from config
Date: Wed, 15 Mar 2023 14:49:45 +0000
Message-ID: <221318.rc1137214421@nixpkgs.nixlore.dev>
In-Reply-To: <221318.rc1137192377@nixpkgs.nixlore.dev>
References: <221318@nixpkgs.nixlore.dev> <221318.rc1137192377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221318#discussion_r1137214421
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/matrix-synapse/default.nix b/pkgs/servers/matrix-synapse/default.nix
> @@ -44,47 +46,93 @@ buildPythonApplication rec {
> [...]
> +      pysaml2
> +    ];
> +    oidc = [
> +      authlib
> +    ];
> +    systemd = lib.optionals (lib.meta.availableOn stdenv.hostPlatform systemd) [
> +      systemd
> +    ];

This is really an edge case and just makes sure that we provide it only, if supported. I don't think I want to invest much more logic here.
