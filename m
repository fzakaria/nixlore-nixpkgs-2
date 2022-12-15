From: "abuibrahim" <abuibrahim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tailscale: honor config.networking.proxy.httpsProxy
Date: Thu, 15 Dec 2022 07:12:26 +0000
Message-ID: <205869.rc1049285145@nixpkgs.nixlore.dev>
In-Reply-To: <205869.rc1047967186@nixpkgs.nixlore.dev>
References: <205869@nixpkgs.nixlore.dev> <205869.rc1047967186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205869#discussion_r1049285145
X-GitHub-Login: abuibrahim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/tailscale.nix b/nixos/modules/services/networking/tailscale.nix
> @@ -60,6 +61,8 @@ in {
>          ''"FLAGS=--tun ${lib.escapeShellArg cfg.interfaceName}"''
>        ] ++ (lib.optionals (cfg.permitCertUid != null) [
>          "TS_PERMIT_CERT_UID=${cfg.permitCertUid}"
> +      ]) ++ (lib.optionals (httpsProxy != null) [
> +        "HTTPS_PROXY=${httpsProxy}"

Tailscale agent code only honors HTTPS_PROXY variable. It's only used to establish control connection with tailscale.io over https.
