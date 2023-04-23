From: "Toalaah" <Toalaah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nordvpn: init at 3.15.5
Date: Sun, 23 Apr 2023 15:59:54 +0000
Message-ID: <220616.c1519099230@nixpkgs.nixlore.dev>
In-Reply-To: <220616@nixpkgs.nixlore.dev>
References: <220616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220616#issuecomment-1519099230
X-GitHub-Login: Toalaah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure if this is an issue only on my end due to some other configuration, but I recently bumped my pkgs from 6b70761ea8c896aff8994eb367d9526686501860 -> 9938cdd812fda47042f17c02785281ef6d75ae9c , causing this package to stop building. Should mention that the package was building and fully functional before this. Anyways, I was able to quite easily fix it by adding `stdenv.cc.cc.lib` to the package's `nativeBuildInputs` as indicated by the error message. Perhaps you find this useful.

```
error: builder for '/nix/store/v9nzmnp6440lrqqyg03np8nv8d525bkd-nordvpn-3.15.5.drv' failed with exit code 1;
       last 10 log lines:
       > setting RPATH to: /nix/store/s44s0yzxw4s7nq108css5lcqck6dg6dz-libxml2-2.10.3/lib
       > setting interpreter of /nix/store/nwsqwgdlp2ghyrk1p7rhm6f153djlq8r-nordvpn-3.15.5/var/lib/nordvpn/openvpn
       > searching for dependencies of /nix/store/nwsqwgdlp2ghyrk1p7rhm6f153djlq8r-nordvpn-3.15.5/var/lib/nordvpn/openvpn
       > auto-patchelf: 1 dependencies could not be satisfied
       > error: auto-patchelf could not satisfy dependency libgcc_s.so.1 wanted by /nix/store/nwsqwgdlp2ghyrk1p7rhm6f153djlq8r-nordvpn-3.15.5/bin/nordvpnd
       > auto-patchelf failed to find all the required dependencies.
       > Add the missing dependencies to --libs or use `--ignore-missing="foo.so.1 bar.so etc.so"`.
       > /nix/store/5s1yg5l36wzgy1dj0vv1ibarc4g7vrdr-stdenv-linux/setup: line 79: pop_var_context: head of shell_variables not a function context
       > /nix/store/5s1yg5l36wzgy1dj0vv1ibarc4g7vrdr-stdenv-linux/setup: line 1457: pop_var_context: head of shell_variables not a function context
       > /nix/store/5s1yg5l36wzgy1dj0vv1ibarc4g7vrdr-stdenv-linux/setup: line 1594: pop_var_context: head of shell_variables not a function context
       For full logs, run 'nix log /nix/store/v9nzmnp6440lrqqyg03np8nv8d525bkd-nordvpn-3.15.5.drv'.
error: 1 dependencies of derivation '/nix/store/c43f1gpbcdg42sfgbyajdaxmmdbg9fdp-nordvpn-3.15.5.drv' failed to build

```
