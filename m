From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Restructure acme module
Date: Wed, 29 Jul 2020 20:27:37 +0000
Message-ID: <91121.rc462568023@nixpkgs.nixlore.dev>
In-Reply-To: <91121.patch.34b5c5c1a408@nixpkgs.nixlore.dev>
References: <91121@nixpkgs.nixlore.dev> <91121.patch.34b5c5c1a408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91121#discussion_r462568023
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/acme.nix b/nixos/tests/acme.nix
> @@ -167,73 +158,151 @@ in import ./make-test-python.nix ({ lib, ... }: {
> [...]
> +
> +
> +      def check_connection(node, domain):
> +          node.succeed(
> +              (
> +                  "openssl s_client -brief -verify 2 -verify_return_error -CAfile /tmp/ca.crt"
> +                  + " -servername {domain} -connect {domain}:443 < /dev/null 2>&1"
> +                  + " | tee /proc/self/fd/2"

same as above.
