From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.asyncua: init at 1.0.0
Date: Tue, 18 Oct 2022 21:06:47 +0000
Message-ID: <196552.rc998713136@nixpkgs.nixlore.dev>
In-Reply-To: <196552.patch.88707c9dc70e@nixpkgs.nixlore.dev>
References: <196552@nixpkgs.nixlore.dev> <196552.patch.88707c9dc70e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196552#discussion_r998713136
X-GitHub-Login: fabaff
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

See https://github.com/FreeOpcUa/opcua-asyncio/blob/master/setup.py#L26

```suggestion
  ] ++ lib.optionals (pythonOlder "3.8") [
    typing-extensions
  ];
```
