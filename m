From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python310Packages.channels: 3.0.5 -> 4.0.0, python310Packages.daphne: 3.0.2 -> 4.0.0
Date: Fri, 21 Oct 2022 10:24:12 +0000
Message-ID: <197042.rc1001628431@nixpkgs.nixlore.dev>
In-Reply-To: <197042.patch.9e597cc63e0d@nixpkgs.nixlore.dev>
References: <197042@nixpkgs.nixlore.dev> <197042.patch.9e597cc63e0d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197042#discussion_r1001628431
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/paperless-ngx/default.nix b/pkgs/applications/office/paperless-ngx/default.nix
> @@ -215,14 +217,21 @@ python.pkgs.pythonPackages.buildPythonApplication rec {
> [...]
>  
> +  disabledTests = [
> +    # Tests require a running Redis instance
> +    "test_consume_barcode_file"
> +    "test_consume_barcode_tiff_file"
> +    "test_consume_barcode_supported_no_extension_file"
> +  ];
> +

why this change? Before this PR, `paperless-ngx` tests did not need a running Redis instance and all tests pass before..
