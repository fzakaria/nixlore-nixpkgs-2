From: "mutantmell" <mutantmell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/wireguard add endpointFile option
Date: Sun, 05 Mar 2023 05:46:14 +0000
Message-ID: <219618.rc1125602102@nixpkgs.nixlore.dev>
In-Reply-To: <219618.rc1125599784@nixpkgs.nixlore.dev>
References: <219618@nixpkgs.nixlore.dev> <219618.rc1125599784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219618#discussion_r1125602102
X-GitHub-Login: mutantmell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/wireguard.nix b/nixos/modules/services/networking/wireguard.nix
> @@ -223,7 +223,30 @@ let
> [...]
> +      };
> +
> +      endpointFile = mkOption {
> +        default = null;
> +        example = "/run/secrets/peer.address";
> +        type = with types; nullOr str;
> +        description = lib.mdDoc ''
> +          File Containing the endpoint IP or hostname of the peer,

I made a local change to the `file-config` test to make it use IPv6, and it worked.  In general, this should support anything that's usable by directly specifying it in `endpoint`.
