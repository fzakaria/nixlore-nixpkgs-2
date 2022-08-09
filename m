From: "orbistertius" <orbistertius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: VS Code: Retry as Sudo doesn't work since 1.70
Date: Tue, 09 Aug 2022 18:43:44 +0000
Message-ID: <185662.c1209749026@nixpkgs.nixlore.dev>
In-Reply-To: <185662@nixpkgs.nixlore.dev>
References: <185662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/185662#issuecomment-1209749026
X-GitHub-Login: orbistertius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSamus I'm not able to reproduce the error message: are you running a polkit authentication agent?

With VS Code version 1.69.2, without polkit authentication agent installed, I had a different error message: 

![Selection_001](https://user-images.githubusercontent.com/1592773/183733134-7b2c2129-e82a-4831-b79d-d483cf18952d.png)

To fix this, I installed packages polkit and polkit_gnome.
Since I use i3, I also needed to run the polkit authentication agent , for example running the desktop file /run/current-system/sw/etc/xdg/autostart/polkit-gnome-authentication-agent-1.desktop with dex (Gnome runs it automatically but i3 does not).

With polkit authentication agent running, after "Retry with Sudo..." you will have a dialog asking the password for sudo.

With this setup working, I then updated VS Code to the unstable channel, v. 1.70.0, and it's working, no error messages.

```
[emiliano@galactica:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.59, NixOS, 22.05 (Quokka), 22.05.2322.92fe622fdfe`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.1`
 - channels(root): `"nixos-22.05, nixos-unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

```
