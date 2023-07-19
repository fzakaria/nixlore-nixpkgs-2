From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mullvad.openvpn-mullvad: 2.5.3 -> 2.6.0
Date: Wed, 19 Jul 2023 11:24:19 +0000
Message-ID: <242385.rc1267936281@nixpkgs.nixlore.dev>
In-Reply-To: <242385.patch.6957eb64cd01@nixpkgs.nixlore.dev>
References: <242385@nixpkgs.nixlore.dev> <242385.patch.6957eb64cd01@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242385#discussion_r1267936281
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mullvad/openvpn.nix b/pkgs/applications/networking/mullvad/openvpn.nix
> @@ -1,83 +1,108 @@
> [...]
> +, libnl
> +, autoreconfHook
> +, pkg-config
>  }:
>  
>  openvpn.overrideAttrs (oldAttrs:
>    let
> +    inherit (lib) optional;

We are using this in two places where we could just have prefixed optional with ``lib.``.
