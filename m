From: "Vonfry" <Vonfry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fcitx5: `fcitx5-with-addons` should wrap other commands
Date: Thu, 17 Feb 2022 09:21:11 +0000
Message-ID: <160437.c1042734917@nixpkgs.nixlore.dev>
In-Reply-To: <160437@nixpkgs.nixlore.dev>
References: <160437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/160437#issuecomment-1042734917
X-GitHub-Login: Vonfry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I find this annoying because if I'm understanding this right, if I ever accidentally start Fcitx manually, Mozc will be considered an invalid input method and thus would be deleted from my configs, and I would need to reconfigure it again.

I update my fcitx5 and mozc to the master branch and Mozc is loaded by automatically.
1. modify some files and then `nix flake update github:NixOS/nixpkgs/master`
2. `nixos-rebuild --flake '...'`
3. `fcitx5 -r` (This is only needed if you have run a fcitx5, otherwise `fcitx5` is enough.)
4. `fcitx5-config-qt`, mozc is found.

Now everytime system is booted, the fcitx5-mozc is loaded automatically.

<del> > I wasn't aware of this and manually started the process with fcitx-remote, and in that case, mozc doesn't seem to be loaded.</del>

<del>Sorry, I don't know how to start fcitx5 by fcitx5-remote. </del>

<del>For the realpath, you can try `cat $(which fcitx5) | grep ADDONS` and then here is the dir.</del>

> Now my question is, is it intended behavior for Mozc (and presumably other addons) to not be loaded when running it manually?

There is no problem for me when mannually starting a service by `fcitx5 -d` (daemon), `fcitx5` (front ground), or `fcitx5 -r` (replace the current service).

<del>How do you start your fcitx5? </del>
<del>If you use systemd user service, the reason probably is that the old service is not restart or replace by the new one (the path of fcitx5 must be updated which is different from other distrubtions). In this case, you can try `systemctl daemon-reload && systemctl restart --user fcitx5-daemon` (this will break some application to use input method due to the old process is killed.) or just reboot your system.</del>

<del>If you are using gnome or kde, autostart may also start a fcitx5 (`/run/current-system/sw/etc/xdg/autostart/org.fcitx.Fcitx5.desktop`). In this cases, you should kill that process and restart fcitx5 to ensure the new wrapper is used.
In addition, you have to disable systemd service to avoid confliction.</del>

Edit:
I think you'd better check whether there is a running fcitx5 process and it is really killed, whether fcitx5 is started with the wrapper which involves mozc and whether the old autostart or systemd service is used.

Or simply, have you tried to reboot your pc? This can escape from killing process or restarting service manually.
If you don't want to reboot, I suggest you stop your systemd service by `systemctl stop --user fcitx5-daemon` (or disable the `i18n.inputmethod...` or `systemd.user.services.fcitx5-daemon`), kill all other fcitx5 process and then open a new terminal with the newest fcitx5 containing fcitx5-mozc (checked by `realpath ...` or `cat $(which fcitx5 | grep ADDON`). Now, start `fcitx5` and check mozc again. If it still doesn't exist, you can try to replace `fcitx5` with `fcitx5 --verbose ...` to see the output about loading addons.
