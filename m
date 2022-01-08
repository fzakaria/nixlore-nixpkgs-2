From: "kevincox" <kevincox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mautrix-facebook: Remove max version requirements.
Date: Sat, 08 Jan 2022 23:43:44 +0000
Message-ID: <154067.rc780718078@nixpkgs.nixlore.dev>
In-Reply-To: <154067.patch.16e552207519@nixpkgs.nixlore.dev>
References: <154067@nixpkgs.nixlore.dev> <154067.patch.16e552207519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154067#discussion_r780718078
X-GitHub-Login: kevincox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/mautrix-facebook/default.nix b/pkgs/servers/mautrix-facebook/default.nix
> @@ -32,6 +32,11 @@ python3.pkgs.buildPythonPackage rec {
> [...]
>    ] ++ lib.optional enableSystemd systemd;
> 
> +  patchPhase = ''
> +    # Drop version limiting so that every dependency update doesn't break this package.
> +    sed -i -e 's/,<.*//' requirements.txt
> +  '';
> +
>    doCheck = false;

This appears to be incompatible with the new version of the mautrix library.
```
% result/bin/mautrix-facebook --version
Traceback (most recent call last):
  File "/nix/store/rppr9s436950i1dlzknbmz40m2xqqnxc-python3-3.9.9/lib/python3.9/runpy.py", line 197, in _run_module_as_main
    return _run_code(code, main_globals, None,
  File "/nix/store/rppr9s436950i1dlzknbmz40m2xqqnxc-python3-3.9.9/lib/python3.9/runpy.py", line 87, in _run_code
    exec(code, run_globals)
  File "/nix/store/fcr3jf9jc5s62nw7py3q20gl8nhl3h31-python3.9-mautrix-facebook-0.3.2/lib/python3.9/site-packages/mautrix_facebook/__main__.py", line 27, in <module>
    from .user import User
  File "/nix/store/fcr3jf9jc5s62nw7py3q20gl8nhl3h31-python3.9-mautrix-facebook-0.3.2/lib/python3.9/site-packages/mautrix_facebook/user.py", line 27, in <module>
    from mautrix.bridge import BaseUser, BridgeState, async_getter_lock
ImportError: cannot import name 'BridgeState' from 'mautrix.bridge' (/nix/store/rwy0q3kfy9bp4dqqrywdz0lb9yxaz62q-python3.9-mautrix-0.14.3/lib/python3.9/site-packages/mautrix/bridge/__init__.py)
```
