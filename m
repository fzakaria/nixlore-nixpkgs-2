From: "ilya-fedin" <ilya-fedin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Icons do not render in GNOME applications
Date: Sun, 03 Apr 2022 01:52:53 +0000
Message-ID: <166750.c1086758045@nixpkgs.nixlore.dev>
In-Reply-To: <166750@nixpkgs.nixlore.dev>
References: <166750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/166750#issuecomment-1086758045
X-GitHub-Login: ilya-fedin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Check that your VNC session is actual session in the eyes of systemd: `loginctl`. If it is, make sure `systemd --user` instance is running for your user (e.g. by grepping `ps aux`), if it is, check dbus status: `systemctl --user status dbus`, it should running.
