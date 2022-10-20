From: "harvidsen" <harvidsen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.asyncua: init at 1.0.0
Date: Thu, 20 Oct 2022 12:40:57 +0000
Message-ID: <196552.rc1000572702@nixpkgs.nixlore.dev>
In-Reply-To: <196552.rc998713136@nixpkgs.nixlore.dev>
References: <196552@nixpkgs.nixlore.dev> <196552.rc998713136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196552#discussion_r1000572702
X-GitHub-Login: harvidsen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/asyncua/default.nix b/pkgs/development/python-modules/asyncua/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +    aiosqlite
> +    aiofiles
> +    pytz
> +    python-dateutil
> +    sortedcontainers
> +    cryptography
> +    typing-extensions
> +  ];

Added `importlib-metadata` as conditional dependency for `pythonOlder "3.8"`, as it says in [setup.py](https://github.com/FreeOpcUa/opcua-asyncio/blob/master/setup.py#L26). Is there a similarity between importlib-metadata and typing-extensions i should be aware of? However, build fails with 
```
> ERROR: Could not find a version that satisfies the requirement typing-extensions>=3.7.2 (from aiosqlite) (from versions: none)
> ERROR: No matching distribution found for typing-extensions>=3.7.2
```
on all python versions when `typing-extensions` is not explicitly added. I don't understand why this is not included with `aiosqlite`.
