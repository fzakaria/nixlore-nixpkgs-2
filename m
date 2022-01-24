From: "Synthetica9" <Synthetica9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/test-driver: use an argument instead of the out env-var
Date: Mon, 24 Jan 2022 18:09:26 +0000
Message-ID: <153854.rc791024754@nixpkgs.nixlore.dev>
In-Reply-To: <153854.patch.e17fcbc96630@nixpkgs.nixlore.dev>
References: <153854@nixpkgs.nixlore.dev> <153854.patch.e17fcbc96630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153854#discussion_r791024754
X-GitHub-Login: Synthetica9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-driver/test_driver/__init__.py b/nixos/lib/test-driver/test_driver/__init__.py
> @@ -63,6 +75,13 @@ def main() -> None:
>          nargs="*",
>          help="vlans to span by the driver",
>      )
> +    arg_parser.add_argument(
> +        "output_directory",

Having this as a positional argument breaks the current interface of allowing `nix build -f . nixosTests.foo && ./result/bin/nixos-test-driver`, would prefer a `--output-directory` flag with default value `$PWD`
