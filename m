From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nginx: first-class PROXY protocol support
Date: Sun, 19 Mar 2023 19:22:37 +0000
Message-ID: <213510.rc1141454916@nixpkgs.nixlore.dev>
In-Reply-To: <213510.patch.69bb0f94dee2@nixpkgs.nixlore.dev>
References: <213510@nixpkgs.nixlore.dev> <213510.patch.69bb0f94dee2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213510#discussion_r1141454916
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/nginx-proxyprotocol/generate-certs.nix b/nixos/tests/nginx-proxyprotocol/generate-certs.nix
> @@ -0,0 +1,34 @@
> [...]
> +  mkDerivation ? pkgs.stdenv.mkDerivation
> +}:
> +let
> +  conf = import ./snakeoil-certs.nix;
> +  domain = conf.domain;
> +  domainSanitized = pkgs.lib.replaceStrings ["*"] ["_"] domain;
> +in mkDerivation {
> +  name = "test-certs";

We should probably use runCommand here
