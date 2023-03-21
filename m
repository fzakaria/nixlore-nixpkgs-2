From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos/matrix-synapse: Allow passing extras, discover extras from config
Date: Tue, 21 Mar 2023 09:23:31 +0000
Message-ID: <221318.rc1143085856@nixpkgs.nixlore.dev>
In-Reply-To: <221318.rc1137192377@nixpkgs.nixlore.dev>
References: <221318@nixpkgs.nixlore.dev> <221318.rc1137192377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221318#discussion_r1143085856
X-GitHub-Login: SuperSandro2000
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

The problem is that when it is not available we just silently eat that and also that the config setting does not work.
