From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] maintainers/scripts/update.nix: Increase type annotation coverage
Date: Thu, 20 Apr 2023 08:04:56 +0000
Message-ID: <227209.rc1172227526@nixpkgs.nixlore.dev>
In-Reply-To: <227209.patch.8a90d29db7c3@nixpkgs.nixlore.dev>
References: <227209@nixpkgs.nixlore.dev> <227209.patch.8a90d29db7c3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227209#discussion_r1172227526
X-GitHub-Login: jtojnar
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

If you know a nicer data validation library, please let me know.

- `jsons` has [nice docs](https://jsons.readthedocs.io/en/latest/index.html) but does not have type library stubs or py.typed marker
- `json-strong-typing` is not packaged
- [`dataclasses-json`](https://github.com/lidatong/dataclasses-json) has ugly API and types are [currently broken](https://github.com/lidatong/dataclasses-json/pull/371)
- `pydantic` has [baroque API](https://docs.pydantic.dev/usage/dataclasses/) and does [automatic coercion](https://docs.pydantic.dev/usage/types/#strict-types) :nauseated_face:
