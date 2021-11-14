From: "WolfangAukang" <WolfangAukang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rare: init at 1.8.8
Date: Sun, 14 Nov 2021 22:44:22 +0000
Message-ID: <145637.rc748922635@nixpkgs.nixlore.dev>
In-Reply-To: <145637.rc748665185@nixpkgs.nixlore.dev>
References: <145637@nixpkgs.nixlore.dev> <145637.rc748665185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145637#discussion_r748922635
X-GitHub-Login: WolfangAukang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/rare/default.nix b/pkgs/games/rare/default.nix
> @@ -0,0 +1,64 @@
> [...]
> +      genericName = "Rare (Epic Games Launcher Open Source Alternative)";
> +    })
> +  ];
> +
> +  dontWrapQtApps = true;
> +
> +  preBuild = ''
> +    # Solves "PermissionError: [Errno 13] Permission denied: '/homeless-shelter'"

Here is the full error message:
```
Traceback (most recent call last):
  File "/build/Rare-1.6.2/nix_run_setup", line 8, in <module>
    exec(compile(getattr(tokenize, 'open', open)(__file__).read().replace('\\r\\n', '\\n'), __file__, 'exec'))
  File "setup.py", line 5, in <module>
    from rare import __version__ as version
  File "/build/Rare-1.6.2/rare/__init__.py", line 16, in <module>
    os.makedirs(cache_dir)
  File "/nix/store/8dxxjbiyxwkvh53q5kh6nydla2anacgi-python3-3.9.6/lib/python3.9/os.py", line 215, in makedirs
    makedirs(head, exist_ok=exist_ok)
  File "/nix/store/8dxxjbiyxwkvh53q5kh6nydla2anacgi-python3-3.9.6/lib/python3.9/os.py", line 215, in makedirs
    makedirs(head, exist_ok=exist_ok)
  File "/nix/store/8dxxjbiyxwkvh53q5kh6nydla2anacgi-python3-3.9.6/lib/python3.9/os.py", line 225, in makedirs
    mkdir(name, mode)
PermissionError: [Errno 13] Permission denied: '/homeless-shelter'
```
Checking the [`__init__.py` file](https://github.com/Dummerle/Rare/blob/746aa671e05fec27b45f112645c2cef2f807b8db/rare/__init__.py#L10), as it hasn't found a cache directory set on `XDG_CACHE_HOME`, it tries to create a `~/.cache/rare` directory. Later, it also tries to find an `XDG_DATA_HOME`, but as there is nothing set, then it also tries to create a `~/.local/share/rare/` directory.
