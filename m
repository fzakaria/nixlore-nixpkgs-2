From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/acme: Ensure certs are always protected
Date: Sun, 16 May 2021 17:18:07 +0000
Message-ID: <121750.rc633115293@nixpkgs.nixlore.dev>
In-Reply-To: <121750.patch.083aba4f83b1@nixpkgs.nixlore.dev>
References: <121750@nixpkgs.nixlore.dev> <121750.patch.083aba4f83b1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121750#discussion_r633115293
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/acme.nix b/nixos/tests/acme.nix
> @@ -330,30 +330,38 @@ in import ./make-test-python.nix ({ lib, ... }: {
> [...]
> +              f"test $(find /var/lib/acme/accounts -type f -exec stat -L -c '%a %U %G' {{}} \\; | tee /dev/stderr | grep -v '600 acme {group}' | wc -l) -eq 0"
>            )
>  
> +      with subtest("Certs are accepted by web server"):
> +          webserver.succeed("systemctl start nginx.service")
> +          check_fullchain(webserver, "a.example.test")
> +          check_issuer(webserver, "a.example.test", "pebble")
> +          check_connection(client, "a.example.test")

These were just moved into a separate subtest :heavy_check_mark:
