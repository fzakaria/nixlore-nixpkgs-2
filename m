From: "marijanp" <marijanp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/test-driver: use an argument instead of the out env-var
Date: Mon, 24 Jan 2022 21:47:01 +0000
Message-ID: <153854.rc791176895@nixpkgs.nixlore.dev>
In-Reply-To: <153854.rc791024754@nixpkgs.nixlore.dev>
References: <153854@nixpkgs.nixlore.dev> <153854.rc791024754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153854#discussion_r791176895
X-GitHub-Login: marijanp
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

Do you mean `nix build -f . nixosTests.foo.driver && ./result/bin/nixos-test-driver`?  in that case one just needs to run `nix build -f . nixosTests.foo.driver && ./result/bin/nixos-test-driver . `
I made it positional, because I wanted to make use of the WriteableDir action which checks whether the out-dir exists. Since actions are not executed for default values I removed it. But I will make it optional as you suggest and check whether the out-dir is writeable right after parsing the arguments
