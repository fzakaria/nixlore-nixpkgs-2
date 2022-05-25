From: "MaxSchlueter" <MaxSchlueter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnome-keyring: unable to create new keyring
Date: Wed, 25 May 2022 22:00:59 +0000
Message-ID: <174099.c1137886172@nixpkgs.nixlore.dev>
In-Reply-To: <174099@nixpkgs.nixlore.dev>
References: <174099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/174099#issuecomment-1137886172
X-GitHub-Login: MaxSchlueter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When I enable `services.gnome-keyring` in my home-manager configuration and disable `services.gnome.gnome-keyring` in the system's configuration, I get the following log from the gnome keyring user service:

```
systemd[2305]: Started GNOME Keyring.
gnome-keyring-daemon[2371]: gnome-keyring-daemon: no process capabilities, insecure memory might get used
.gnome-keyring-[2371]: couldn't access control socket: /run/user/1000/keyring/control: No such file or directory
gnome-keyring-daemon[2371]: couldn't access control socket: /run/user/1000/keyring/control: No such file or directory
```

When I try to create a new keyring the following 2 lines appear:

```
gnome-keyring-daemon[2371]: couldn't initialize prompt: GDBus.Error:org.freedesktop.DBus.Error.Spawn.ChildExited: Process org.gnome.keyring.SystemPrompter exited with status 1
gnome-keyring-[2371]: couldn't initialize prompt: GDBus.Error:org.freedesktop.DBus.Error.Spawn.ChildExited: Process org.gnome.keyring.SystemPrompter exited with statuis 1
```

Adding `gcr` to `home.packages` didn't help, I also tried setting `services.dbus.packages = [ pkgs.gnome.gnome-keyring pkgs.gcr ]`. I think I'm running into https://github.com/nix-community/home-manager/issues/1454
