From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/test-driver: use pythons logging module
Date: Tue, 25 Aug 2020 08:55:06 +0000
Message-ID: <96254.rc476288384@nixpkgs.nixlore.dev>
In-Reply-To: <96254.patch.87214dbd10be@nixpkgs.nixlore.dev>
References: <96254@nixpkgs.nixlore.dev> <96254.patch.87214dbd10be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96254#discussion_r476288384
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-driver/test-driver.py b/nixos/lib/test-driver/test-driver.py
> @@ -88,22 +89,25 @@
> [...]
> +logger.setLevel(logging.INFO)
>  
> -def eprint(*args: object, **kwargs: Any) -> None:
> -    print(*args, file=sys.stderr, **kwargs)
> +
> +class MachineLogAdapter(logging.LoggerAdapter):
> +    def process(self, msg: str, kwargs: Any) -> Any:
> +        return "[%s] %s" % (self.extra["machine"], msg), kwargs

```suggestion
        return f"[{self.extra["machine"]}] {msg}", kwargs
```
