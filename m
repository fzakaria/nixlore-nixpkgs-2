From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.mautrix: 0.18.9 -> 0.19.3
Date: Fri, 04 Aug 2023 14:31:35 +0000
Message-ID: <213717.rc1284502734@nixpkgs.nixlore.dev>
In-Reply-To: <213717.patch.e33dc05e71fa@nixpkgs.nixlore.dev>
References: <213717@nixpkgs.nixlore.dev> <213717.patch.e33dc05e71fa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213717#discussion_r1284502734
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mautrix/default.nix b/pkgs/development/python-modules/mautrix/default.nix
> @@ -1,40 +1,67 @@
> [...]
>      aiohttp
> +    attrs
> +    yarl
> +  ];
>  
> -    # defined in optional-requirements.txt
> -    sqlalchemy
> -    aiosqlite

@NickCao Why is it correct to remove these database dependencies from `propagatedBuildInputs` and have them only in `checkInputs`?

This breaks `mautrix` for me, e.g. [nix-matrix-appservices](https://gitlab.com/coffeetables/nix-matrix-appservices) fails with `Unknown database scheme sqlite. Perhaps you forgot to install aiosqlite?`:

```
[2023-08-04 04:40:25,423] [INFO@mau.init] Initializing mautrix-signal 0.4.2+dev.unknown
[2023-08-04 04:40:25,424] [CRITICAL@mau.init] Unexpected error in initialization
Traceback (most recent call last):
  File "/nix/store/8jcxgw1aip7hi3hv6bxlpl53rk6ir71z-python3.10-mautrix-0.19.14/lib/python3.10/site-packages/mautrix/util/async_db/database.py", line 68, in create
    impl = cls.schemes[url.scheme]
KeyError: 'sqlite'
The above exception was the direct cause of the following exception:
Traceback (most recent call last):
  File "/nix/store/8jcxgw1aip7hi3hv6bxlpl53rk6ir71z-python3.10-mautrix-0.19.14/lib/python3.10/site-packages/mautrix/util/program.py", line 101, in _prepare
    self.prepare()
  File "/nix/store/8jcxgw1aip7hi3hv6bxlpl53rk6ir71z-python3.10-mautrix-0.19.14/lib/python3.10/site-packages/mautrix/bridge/bridge.py", line 130, in prepare
    self.prepare_db()
  File "/nix/store/9irbm2yy86r0sis3jgbqns50ykbsdvd7-python3.10-mautrix-signal-0.4.2/lib/python3.10/site-packages/mautrix_signal/__main__.py", line 57, in prepare_db
    super().prepare_db()
  File "/nix/store/8jcxgw1aip7hi3hv6bxlpl53rk6ir71z-python3.10-mautrix-0.19.14/lib/python3.10/site-packages/mautrix/bridge/bridge.py", line 192, in prepare_db
    self.db = Database.create(
  File "/nix/store/8jcxgw1aip7hi3hv6bxlpl53rk6ir71z-python3.10-mautrix-0.19.14/lib/python3.10/site-packages/mautrix/util/async_db/database.py", line 76, in create
    raise RuntimeError(
RuntimeError: Unknown database scheme sqlite. Perhaps you forgot to install aiosqlite?
```
