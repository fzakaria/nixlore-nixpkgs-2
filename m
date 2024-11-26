From: "sulincix" <sulincix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Sway refuses to start with LightDM
Date: Tue, 26 Nov 2024 23:30:33 +0000
Message-ID: <146912.c2502179199@nixpkgs.nixlore.dev>
In-Reply-To: <146912@nixpkgs.nixlore.dev>
References: <146912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/146912#issuecomment-2502179199
X-GitHub-Login: sulincix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```sh
#!/bin/bash
if [ ${XDG_SESSION_TYPE} == "wayland" ] ; then
    # Wait until the Xorg process for the user finishes
    while pgrep -u 0 Xorg > /dev/null; do
        sleep 0.1
    done
    if [ "${XDG_RUNTIME_DIR}" == "" ] ; then
        export XDG_RUNTIME_DIR=/tmp/runtime-$USER
        mkdir -p ${XDG_RUNTIME_DIR}
    fi
    exec env dbus-run-session $@
else
    exec /etc/X11/xinit/Xsession $@
fi
```
I rewrote /usr/bin/lightdm-session file. It works for me.
