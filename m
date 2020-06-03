From: "pstch" <pstch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/dbus : Restarting the dbus service blocks for +5 seconds, waiting for a timeout on nscd
Date: Wed, 03 Jun 2020 15:31:12 +0000
Message-ID: <89123.c638273794@nixpkgs.nixlore.dev>
In-Reply-To: <89123@nixpkgs.nixlore.dev>
References: <89123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/89123#issuecomment-638273794
X-GitHub-Login: pstch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here is the output of `systemd-cgls --full` : [systemd-cgls.txt](https://github.com/NixOS/nixpkgs/files/4724322/systemd-cgls.txt).

Here is the output of `journalctl` when `dbus` is stopping : [dbus-restart-logs.txt](https://github.com/NixOS/nixpkgs/files/4724390/dbus-restart-logs.txt). We can see that the `display-manager` service fails because it `Failed to get D-Bus connection`. The display manager I use is LightDM.

Note that this particular problem might be best for another issue, here I was more interested in reporting the 5/10 second delay in restarting D-Bus.
