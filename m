From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tailscale: allow to set `TS_PERMIT_CERT_UID` env variable
Date: Sun, 17 Apr 2022 09:55:25 +0000
Message-ID: <169029.rc851731998@nixpkgs.nixlore.dev>
In-Reply-To: <169029.rc851729754@nixpkgs.nixlore.dev>
References: <169029@nixpkgs.nixlore.dev> <169029.rc851729754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169029#discussion_r851731998
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/tailscale.nix b/nixos/modules/services/networking/tailscale.nix
> @@ -21,6 +21,12 @@ in {
>        description = ''The interface name for tunnel traffic. Use "userspace-networking" (beta) to not use TUN.'';
>      };
>  
> +    permitCertUid = mkOption {
> +      type = types.str;
> +      default = "";

it's more for consistency with other modules. "null means not set" is a good convention to have :)
