From: "blaggacao" <blaggacao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/test-driver: normalize the python entrypoint
Date: Sun, 06 Jun 2021 17:22:16 +0000
Message-ID: <125979.rc646162095@nixpkgs.nixlore.dev>
In-Reply-To: <125979.patch.926fb9396881@nixpkgs.nixlore.dev>
References: <125979@nixpkgs.nixlore.dev> <125979.patch.926fb9396881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125979#discussion_r646162095
X-GitHub-Login: blaggacao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-driver/test-driver.py b/nixos/lib/test-driver/test-driver.py
> @@ -974,25 +910,58 @@ def subtest(name: str) -> Iterator[None]:
> [...]
> +    )
> +
> +    args = arg_parser.parse_args()
> +    global test_script
> +
> +    def test_script() -> None:
> +        with log.nested("running the VM test script"):
> +            exec(args.test_script)

oooops, this is a file. tbd.
