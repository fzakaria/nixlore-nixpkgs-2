From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Restructure acme module
Date: Wed, 29 Jul 2020 20:27:28 +0000
Message-ID: <91121.rc462567929@nixpkgs.nixlore.dev>
In-Reply-To: <91121.patch.34b5c5c1a408@nixpkgs.nixlore.dev>
References: <91121@nixpkgs.nixlore.dev> <91121.patch.34b5c5c1a408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91121#discussion_r462567929
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/acme.nix b/nixos/tests/acme.nix
> @@ -167,73 +158,151 @@ in import ./make-test-python.nix ({ lib, ... }: {
> [...]
> +
> +      # Ensure cert comes before chain in fullchain.pem
> +      def check_fullchain(node, cert_name):
> +          node.succeed(
> +              (
> +                  "openssl crl2pkcs7 -nocrl -certfile /var/lib/acme/{cert_name}/fullchain.pem"
> +                  + " | tee /proc/self/fd/2"
> +                  + " | openssl pkcs7 -print_certs -noout | head -1 | grep {cert_name}"

same as above.
