From: "danderson" <danderson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tailscale: honor config.networking.proxy.httpsProxy
Date: Tue, 27 Dec 2022 01:04:38 +0000
Message-ID: <205869.rc1057373681@nixpkgs.nixlore.dev>
In-Reply-To: <205869.rc1047967186@nixpkgs.nixlore.dev>
References: <205869@nixpkgs.nixlore.dev> <205869.rc1047967186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205869#discussion_r1057373681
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

That's not correct. The Tailscale 2021 control protocol uses Noise over plaintext HTTP, and only downgrades to Noise over TLS if the HTTP connection fails. Noise over TLS is much less efficient because it results in double-encryption of every byte, and more RTTs to establish the connection.

https://github.com/tailscale/tailscale/blob/main/control/controlhttp/client.go#L264 is the dial plan for control plane connections. See how it first attempts an HTTP connection before falling through to HTTPS.
If you trace the proxy functions all the way down, you'll see that on NixOS it'll end up using https://cs.opensource.google/go/go/+/refs/tags/go1.19.4:src/net/http/transport.go;l=439 from net/http, and if you trace _that_ implementation further, you'll see that it uses HTTP_PROXY when dialing http:// URLs: https://cs.opensource.google/go/go/+/refs/tags/go1.19.4:src/vendor/golang.org/x/net/http/httpproxy/proxy.go;l=117;drc=38cfb3be9d486833456276777155980d1ec0823e;bpv=1;bpt=1

Please pass through all vars I listed above from config.networking.proxy.envVars, Go's HTTP proxy logic obeys all three and therefore Tailscale's dialing logic.
