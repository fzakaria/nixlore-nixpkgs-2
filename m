From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] maintainers/scripts/update.nix: Increase type annotation coverage
Date: Wed, 14 Jun 2023 06:43:25 +0000
Message-ID: <227209.rc1229090081@nixpkgs.nixlore.dev>
In-Reply-To: <227209.rc1172227526@nixpkgs.nixlore.dev>
References: <227209@nixpkgs.nixlore.dev> <227209.rc1172227526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227209#discussion_r1229090081
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/scripts/update.py b/maintainers/scripts/update.py
> @@ -12,80 +14,150 @@
> [...]
> -def eprint(*args, **kwargs):
> -    print(*args, file=sys.stderr, **kwargs)
> -
> -async def check_subprocess(*args, **kwargs):
> +T = TypeVar('T')
> +
> +def make_object_from_json_value(value: Any, t: type[T]) -> T:
> +    return cast(T, jsons.load(value, t))

[`cattrs`](https://catt.rs/)?
