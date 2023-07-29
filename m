From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] test-driver: add persistent history
Date: Sat, 29 Jul 2023 14:36:34 +0000
Message-ID: <245879.rc1278307218@nixpkgs.nixlore.dev>
In-Reply-To: <245879.patch.3a7597b8a62d@nixpkgs.nixlore.dev>
References: <245879@nixpkgs.nixlore.dev> <245879.patch.3a7597b8a62d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245879#discussion_r1278307218
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-driver/test_driver/__init__.py b/nixos/lib/test-driver/test_driver/__init__.py
> @@ -105,8 +105,14 @@ def main() -> None:
>          args.output_directory.resolve(),
>          args.keep_vm_state,
>      ) as driver:
> +        history_dir = os.getcwd()
> +        history_path = os.path.join(history_dir, ".nixos-test-history")

can you move these vars into the if-clause? it seems like that's the smallest useful scope.
