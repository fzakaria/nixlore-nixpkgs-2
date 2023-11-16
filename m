From: "iblech" <iblech@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: TigerVNC: .vncserver-wrapped: couldn't find "xinit" on your PATH.
Date: Thu, 16 Nov 2023 20:57:26 +0000
Message-ID: <109500.c1815300910@nixpkgs.nixlore.dev>
In-Reply-To: <109500@nixpkgs.nixlore.dev>
References: <109500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/109500#issuecomment-1815300910
X-GitHub-Login: iblech
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@michaelCTS Unfortunately I'm afraid I think this will not work, as I alluded to [here](https://github.com/NixOS/nixpkgs/issues/109500#issuecomment-764993943).

Personally, I have no use for the modern Xsession infrastructure and just use the following simple custom replacement script for booting up a VNC session:
```
#!/usr/bin/env bash

# prepare Xauthority file
cookie=$(mcookie)
xauth -f $HOME/.Xauthority source - <<EOF
add $HOSTNAME:1 . $cookie 
add $HOSTNAME/unix:1 . $cookie
EOF

# logic lifted from sx 
trap 'DISPLAY=:1 exec xterm & wait "$!"' USR1
(trap "" USR1 && exec Xvnc :1 -auth $HOME/.Xauthority -desktop $HOSTNAME:1) & pid=$!
wait "$pid"
```
Perhaps we should include a version of this in our package?
