From: "ilya-fedin" <ilya-fedin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/sddm: enable Wayland support
Date: Sat, 08 Jul 2023 15:17:55 +0000
Message-ID: <242009.c1627376903@nixpkgs.nixlore.dev>
In-Reply-To: <242009@nixpkgs.nixlore.dev>
References: <242009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242009#issuecomment-1627376903
X-GitHub-Login: ilya-fedin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, looks like that, sddm's wrapper environment + sddm-greeter's wrapper environment
```
   sudo sh -c "tr '\0' '\n' < /proc/4610/environ" | grep XDG_DATA_DIRS
XDG_DATA_DIRS=/nix/store/77jz9xg9dgzdj9rrmmxpi2zh2db9ynqh-sddm-0.20.0/share:/nix/store/pf15y6ncpm5jss9cfxfb6vy9nw53sbld-linux-pam-1.5.2/share:/nix/store/mfgpfwn7sig9fkzbqyzbfk4gswbzyjbg-fontconfig-2.14.2-lib/share:/nix/store/3dvqpndk3sqxwjqlcbm39a0k20skhs8c-systemd-253.5/share:/nix/store/fr53rm643lg0rp4qmgzzpwsz5xxdqwk0-glib-2.76.3/share:/nix/store/c33y3c1b56my7vkainrbdms7glv5g8qf-gettext-0.21.1/share:/nix/store/29n5vxmqjfy4qips1x66hq6y2m9q0qlp-dbus-1.14.8/share:/nix/store/77jz9xg9dgzdj9rrmmxpi2zh2db9ynqh-sddm-0.20.0/share:/nix/store/pf15y6ncpm5jss9cfxfb6vy9nw53sbld-linux-pam-1.5.2/share:/nix/store/mfgpfwn7sig9fkzbqyzbfk4gswbzyjbg-fontconfig-2.14.2-lib/share:/nix/store/3dvqpndk3sqxwjqlcbm39a0k20skhs8c-systemd-253.5/share:/nix/store/fr53rm643lg0rp4qmgzzpwsz5xxdqwk0-glib-2.76.3/share:/nix/store/c33y3c1b56my7vkainrbdms7glv5g8qf-gettext-0.21.1/share:/nix/store/29n5vxmqjfy4qips1x66hq6y2m9q0qlp-dbus-1.14.8/share:/nix/store/77jz9xg9dgzdj9rrmmxpi2zh2db9ynqh-sddm-0.20.0/share:/nix/store/pf15y6ncpm5jss9cfxfb6vy9nw53sbld-linux-pam-1.5.2/share:/nix/store/mfgpfwn7sig9fkzbqyzbfk4gswbzyjbg-fontconfig-2.14.2-lib/share:/nix/store/3dvqpndk3sqxwjqlcbm39a0k20skhs8c-systemd-253.5/share:/nix/store/fr53rm643lg0rp4qmgzzpwsz5xxdqwk0-glib-2.76.3/share:/nix/store/c33y3c1b56my7vkainrbdms7glv5g8qf-gettext-0.21.1/share:/nix/store/29n5vxmqjfy4qips1x66hq6y2m9q0qlp-dbus-1.14.8/share
   sudo sh -c "tr '\0' '\n' < /proc/1033/environ" | grep XDG_DATA_DIRS
XDG_DATA_DIRS=/nix/store/77jz9xg9dgzdj9rrmmxpi2zh2db9ynqh-sddm-0.20.0/share:/nix/store/pf15y6ncpm5jss9cfxfb6vy9nw53sbld-linux-pam-1.5.2/share:/nix/store/mfgpfwn7sig9fkzbqyzbfk4gswbzyjbg-fontconfig-2.14.2-lib/share:/nix/store/3dvqpndk3sqxwjqlcbm39a0k20skhs8c-systemd-253.5/share:/nix/store/fr53rm643lg0rp4qmgzzpwsz5xxdqwk0-glib-2.76.3/share:/nix/store/c33y3c1b56my7vkainrbdms7glv5g8qf-gettext-0.21.1/share:/nix/store/29n5vxmqjfy4qips1x66hq6y2m9q0qlp-dbus-1.14.8/share
   
```
