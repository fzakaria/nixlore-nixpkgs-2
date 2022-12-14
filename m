From: "danderson" <danderson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tailscale: honor config.networking.proxy.httpsProxy
Date: Wed, 14 Dec 2022 03:07:19 +0000
Message-ID: <205869.rc1047967186@nixpkgs.nixlore.dev>
In-Reply-To: <205869.patch.fb2bf9887938@nixpkgs.nixlore.dev>
References: <205869@nixpkgs.nixlore.dev> <205869.patch.fb2bf9887938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205869#discussion_r1047967186
X-GitHub-Login: danderson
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

We also need to propagate HTTP_PROXY (some of tailscaled's outbound connections are Noise over cleartext HTTP) and NO_PROXY (so things like connecting to localhost still work).

You also probably want to pull the values from config.networking.proxy.envVars.{no_proxy, http_proxy, https_proxy}, because at least no_proxy gets some default value treatment between the user-specified config and the final value.
