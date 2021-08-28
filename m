From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/desktop-manager/none: add option to run XDG autostart files
Date: Sat, 28 Aug 2021 10:18:24 +0000
Message-ID: <127367.c907605706@nixpkgs.nixlore.dev>
In-Reply-To: <127367@nixpkgs.nixlore.dev>
References: <127367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127367#issuecomment-907605706
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It seems this has issues with env variables, so you have to do systemctl --user import-environment manually

This also happens on KDE with `systemdBoot=true`. `systemd` is not bash so it's not able to source your `bashrc` or so. Generally you should not rely on external variables inside systemd unit (so do autostart desktop files) and instead you can explicitly write them in your autostart command (or script).
If you really want to set global environment variables, they should go PAM environments (typically `/etc/pam/environment`). They are system-wide but you can refer to HOME or PAM_USER inside. You can set PAM environments through nixos setting `environment.sessionVariables`.

See also https://github.com/systemd/systemd/issues/20049

> Also systemd doesn't seem to generate unit if it has X-GNOME-Autostart-Phase=Initialization X-KDE-autostart-phase=1 so i had to remove those from the desktop entry.

The startup phase is not supported by systemd yet. So explicitly setting it would make the desktop file be skipped. For normal non-critical programs, startup phase doesn't really matter and there is no need to specify it, yes? There's also an issue about this behavior: https://github.com/systemd/systemd/issues/18791
