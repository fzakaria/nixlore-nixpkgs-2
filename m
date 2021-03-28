From: "turboMaCk" <turboMaCk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Carla: compatibility issues with NSM (because of double wrapping?)
Date: Sun, 28 Mar 2021 11:47:54 +0000
Message-ID: <117781.c808885676@nixpkgs.nixlore.dev>
In-Reply-To: <117781@nixpkgs.nixlore.dev>
References: <117781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/117781#issuecomment-808885676
X-GitHub-Login: turboMaCk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

got it:

```
 cat /nix/store/3lqw7fib4nfrba989qcsqqzpbgzhx1m1-carla-2.2.0/bin/.carla-wrapped
#!/nix/store/w65ydq10abi813fi7d5j7afdcrxj3aqq-bash-4.4-p23/bin/bash

PYTHON=$(which python3 2>/dev/null)

if [ ! -f ${PYTHON} ]; then
  PYTHON=python
fi

if [ "$1" = "--gdb" ]; then
  PYTHON="gdb --args $PYTHON"
fi

INSTALL_PREFIX="/nix/store/3lqw7fib4nfrba989qcsqqzpbgzhx1m1-carla-2.2.0"
export PATH="$INSTALL_PREFIX"/lib/carla:$PATH
exec $PYTHON "$INSTALL_PREFIX"/share/carla/carla --with-appname="$0" --with-libprefix="$INSTALL_PREFIX" "$@"
```

~I suspect this is part of carla rather than something that is specific to nixos.~ It's python wrapper. Anyway `$0` will become `.carla-wrapped` rather than `carla`.  The another wrapper that nixos is using is `/nix/store/3lqw7fib4nfrba989qcsqqzpbgzhx1m1-carla-2.2.0/bin/carla`
