From: "hw-lunemann" <hw-lunemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steam: gamescope fails to launch when used from within steam
Date: Sat, 11 Feb 2023 18:47:09 +0000
Message-ID: <214275.c1426851149@nixpkgs.nixlore.dev>
In-Reply-To: <214275@nixpkgs.nixlore.dev>
References: <214275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/214275#issuecomment-1426851149
X-GitHub-Login: hw-lunemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/pull/215837 would allow `gamescope` to run with `steam-run gamescope` without having to manually chown /tmp/.X11-unix but running `gamescope` from within steam as described above is still broken.

gamescope dies with this error:
```
Xwayland: symbol lookup error: /nix/store/ip8l0dbilm0vayy5wqgghn05vsqp8130-libkrb5-1.20.1/lib/libcom_err.so.3: undefined symbol: k5_os_mutex_destroy, version krb5support_0_MIT
wlserver: [xwayland/server.c:247] Xwayland startup failed, not setting up xwm
```
However :
```
[nix-shell:/nix/store/ip8l0dbilm0vayy5wqgghn05vsqp8130-libkrb5-1.20.1/lib]$ readelf -Ws libcom_err.so.3 | awk '{print $8}' | grep k5_os_mutex_destroy
k5_os_mutex_destroy@krb5support_0_MIT
k5_os_mutex_destroy@krb5support_0_MIT
```
So that symbol is actually defined but Xwayland thinks it's not for some reason.
