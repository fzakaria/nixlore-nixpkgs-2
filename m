From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Restructure acme module
Date: Wed, 29 Jul 2020 20:27:17 +0000
Message-ID: <91121.rc462567852@nixpkgs.nixlore.dev>
In-Reply-To: <91121.patch.34b5c5c1a408@nixpkgs.nixlore.dev>
References: <91121@nixpkgs.nixlore.dev> <91121.patch.34b5c5c1a408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91121#discussion_r462567852
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/acme.nix b/nixos/tests/acme.nix
> @@ -167,73 +158,151 @@ in import ./make-test-python.nix ({ lib, ... }: {
> [...]
> +              node.succeed(
> +                  (
> +                      "openssl x509 -noout -issuer -in /var/lib/acme/{cert_name}/{fname}"
> +                      + " | tee /proc/self/fd/2"
> +                      + " | cut -d'=' -f2-"
> +                      + ' | grep "$(openssl x509 -noout -subject -in /var/lib/acme/{cert_name}/chain.pem'
> +                      + " | cut -d'=' -f2-)\""
> +                      + " | grep -i '{issuer}'"

I would make this a multi-line script for readability:

"""
openssl ...
"""
