From: "Synthetica9" <Synthetica9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] nixos-vm/tests: Refactor nixos-vm tests
Date: Thu, 03 Jun 2021 21:45:37 +0000
Message-ID: <125418.rc645147326@nixpkgs.nixlore.dev>
In-Reply-To: <125418.patch.75750bc905bd@nixpkgs.nixlore.dev>
References: <125418@nixpkgs.nixlore.dev> <125418.patch.75750bc905bd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125418#discussion_r645147326
X-GitHub-Login: Synthetica9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-driver/lib/driver.py b/nixos/lib/test-driver/lib/driver.py
> @@ -0,0 +1,175 @@
> [...]
> +    def subtest(self, name: str) -> Iterator[None]:
> +        with self.log.nested(name):
> +            try:
> +                yield
> +                return True
> +            except Exception as e:
> +                self.log.log(f'Test "{name}" failed with error: "{e}"')
> +                raise e

One of the few cases you actually want a bare `except`:

```python
except:
   log(...)
   raise
```
