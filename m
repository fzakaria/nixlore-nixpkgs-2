From: "tex" <tex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: TigerVNC: .vncserver-wrapped: couldn't find "xinit" on your PATH.
Date: Sat, 16 Jan 2021 14:14:58 +0000
Message-ID: <109500.c761570450@nixpkgs.nixlore.dev>
In-Reply-To: <109500@nixpkgs.nixlore.dev>
References: <109500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/109500#issuecomment-761570450
X-GitHub-Login: tex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also from Arch forum (https://bbs.archlinux.org/viewtopic.php?pid=1925998#p1925998)

- Delete your previous own created unit (likely is like the wiki instructed here), package has one on its own now and that's the one that works and doesn't use vncserver directly like before but vncsession-start. Don't forget to systemctl daemon-reload, /etc/systemd/system has priority so systemd should be using that instead of the package supplied one in /usr/lib/systemd/system
- You need a display manager, xorg-xdm DOESN'T work so lightdm must be used. I didn't use one before at all (headless machine, connecting to VNC via SSH tunnel) so I installed lightdm, otherwise TigerVNC can't start (No Xsession file available, vncsession-start just exits with status 0). Just install it, you don't need to configure it with a greeter or something else. I tried starting lightdm out of curiosity and it failed (status 1/FAILURE) but it doesn't matter for TigerVNC.
- Add your user and display on /etc/tigervnc/vncserver.users, otherwise the unit doesn't know which display and user to use ("No user configured for display :1")
