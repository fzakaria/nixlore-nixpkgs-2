From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Pantheon: Settings - About: NixOS logo missing
Date: Thu, 22 Jul 2021 18:22:12 +0000
Message-ID: <101221.c885135212@nixpkgs.nixlore.dev>
In-Reply-To: <101221@nixpkgs.nixlore.dev>
References: <101221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101221#issuecomment-885135212
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can still reproduce the issue with Pantheon 6, but also with `gnome.gnome-control-center`.

![Screenshot from 2021-07-22 20-02-50](https://user-images.githubusercontent.com/91113/126687294-c9f2208e-d1bd-45c0-be36-56a25ad82af4.png)

It seem not to happen with fresh installs.

The logo with the name `nix-snowflake` is used, see

```
[davidak@gaming:~]$ cat /etc/os-release 
NAME=NixOS
ID=nixos
VERSION="21.11.git.165c18ade65 (Porcupine)"
VERSION_CODENAME=porcupine
VERSION_ID="21.11.git.165c18ade65"
PRETTY_NAME="NixOS 21.11 (Porcupine)"
LOGO="nix-snowflake"
HOME_URL="https://nixos.org/"
DOCUMENTATION_URL="https://nixos.org/learn.html"
SUPPORT_URL="https://nixos.org/community.html"
BUG_REPORT_URL="https://github.com/NixOS/nixpkgs/issues"
```

I do have such files in nix store, but maybe the package `nixos-icons` is not installed in the current system for some reason.

```
[davidak@gaming:~]$ sudo find / -name 'nix-snowflake.*'
[sudo] password for davidak: 
find: ‘/run/user/1000/gvfs’: Permission denied
/nix/store/zd13xszbsb3jpsa28ayz99c60q87grcp-nixos-icons-2021-02-24/share/icons/hicolor/scalable/apps/nix-snowflake.svg
/nix/store/zd13xszbsb3jpsa28ayz99c60q87grcp-nixos-icons-2021-02-24/share/icons/hicolor/1024x1024/apps/nix-snowflake.png
/nix/store/zd13xszbsb3jpsa28ayz99c60q87grcp-nixos-icons-2021-02-24/share/icons/hicolor/48x48/apps/nix-snowflake.png
/nix/store/zd13xszbsb3jpsa28ayz99c60q87grcp-nixos-icons-2021-02-24/share/icons/hicolor/96x96/apps/nix-snowflake.png
/nix/store/zd13xszbsb3jpsa28ayz99c60q87grcp-nixos-icons-2021-02-24/share/icons/hicolor/128x128/apps/nix-snowflake.png
/nix/store/zd13xszbsb3jpsa28ayz99c60q87grcp-nixos-icons-2021-02-24/share/icons/hicolor/24x24/apps/nix-snowflake.png
/nix/store/zd13xszbsb3jpsa28ayz99c60q87grcp-nixos-icons-2021-02-24/share/icons/hicolor/32x32/apps/nix-snowflake.png
/nix/store/zd13xszbsb3jpsa28ayz99c60q87grcp-nixos-icons-2021-02-24/share/icons/hicolor/256x256/apps/nix-snowflake.png
/nix/store/zd13xszbsb3jpsa28ayz99c60q87grcp-nixos-icons-2021-02-24/share/icons/hicolor/512x512/apps/nix-snowflake.png
/nix/store/zd13xszbsb3jpsa28ayz99c60q87grcp-nixos-icons-2021-02-24/share/icons/hicolor/64x64/apps/nix-snowflake.png
/nix/store/zd13xszbsb3jpsa28ayz99c60q87grcp-nixos-icons-2021-02-24/share/icons/hicolor/16x16/apps/nix-snowflake.png
/nix/store/zd13xszbsb3jpsa28ayz99c60q87grcp-nixos-icons-2021-02-24/share/icons/hicolor/72x72/apps/nix-snowflake.png
/nix/store/3ngjivliq4pcb2gwcg97szn4w1yr65f0-nixos-icons-2021-02-24/share/icons/hicolor/scalable/apps/nix-snowflake.svg
/nix/store/3ngjivliq4pcb2gwcg97szn4w1yr65f0-nixos-icons-2021-02-24/share/icons/hicolor/1024x1024/apps/nix-snowflake.png
/nix/store/3ngjivliq4pcb2gwcg97szn4w1yr65f0-nixos-icons-2021-02-24/share/icons/hicolor/48x48/apps/nix-snowflake.png
/nix/store/3ngjivliq4pcb2gwcg97szn4w1yr65f0-nixos-icons-2021-02-24/share/icons/hicolor/96x96/apps/nix-snowflake.png
/nix/store/3ngjivliq4pcb2gwcg97szn4w1yr65f0-nixos-icons-2021-02-24/share/icons/hicolor/128x128/apps/nix-snowflake.png
/nix/store/3ngjivliq4pcb2gwcg97szn4w1yr65f0-nixos-icons-2021-02-24/share/icons/hicolor/24x24/apps/nix-snowflake.png
/nix/store/3ngjivliq4pcb2gwcg97szn4w1yr65f0-nixos-icons-2021-02-24/share/icons/hicolor/32x32/apps/nix-snowflake.png
/nix/store/3ngjivliq4pcb2gwcg97szn4w1yr65f0-nixos-icons-2021-02-24/share/icons/hicolor/256x256/apps/nix-snowflake.png
/nix/store/3ngjivliq4pcb2gwcg97szn4w1yr65f0-nixos-icons-2021-02-24/share/icons/hicolor/512x512/apps/nix-snowflake.png
/nix/store/3ngjivliq4pcb2gwcg97szn4w1yr65f0-nixos-icons-2021-02-24/share/icons/hicolor/64x64/apps/nix-snowflake.png
/nix/store/3ngjivliq4pcb2gwcg97szn4w1yr65f0-nixos-icons-2021-02-24/share/icons/hicolor/16x16/apps/nix-snowflake.png
/nix/store/3ngjivliq4pcb2gwcg97szn4w1yr65f0-nixos-icons-2021-02-24/share/icons/hicolor/72x72/apps/nix-snowflake.png
/nix/store/nklf9m0i30agdl7r2baqpzldjch8hk3f-system-path/share/icons/hicolor/scalable/apps/nix-snowflake.svg
/nix/store/nklf9m0i30agdl7r2baqpzldjch8hk3f-system-path/share/icons/hicolor/48x48/apps/nix-snowflake.png
/nix/store/nklf9m0i30agdl7r2baqpzldjch8hk3f-system-path/share/icons/hicolor/96x96/apps/nix-snowflake.png
/nix/store/nklf9m0i30agdl7r2baqpzldjch8hk3f-system-path/share/icons/hicolor/128x128/apps/nix-snowflake.png
/nix/store/nklf9m0i30agdl7r2baqpzldjch8hk3f-system-path/share/icons/hicolor/24x24/apps/nix-snowflake.png
/nix/store/nklf9m0i30agdl7r2baqpzldjch8hk3f-system-path/share/icons/hicolor/32x32/apps/nix-snowflake.png
/nix/store/nklf9m0i30agdl7r2baqpzldjch8hk3f-system-path/share/icons/hicolor/256x256/apps/nix-snowflake.png
/nix/store/nklf9m0i30agdl7r2baqpzldjch8hk3f-system-path/share/icons/hicolor/512x512/apps/nix-snowflake.png
/nix/store/nklf9m0i30agdl7r2baqpzldjch8hk3f-system-path/share/icons/hicolor/64x64/apps/nix-snowflake.png
/nix/store/nklf9m0i30agdl7r2baqpzldjch8hk3f-system-path/share/icons/hicolor/16x16/apps/nix-snowflake.png
/nix/store/nklf9m0i30agdl7r2baqpzldjch8hk3f-system-path/share/icons/hicolor/72x72/apps/nix-snowflake.png
/nix/store/72hvxa4cvlj00ii718nsnj7ii39w6ddm-nixos-icons-2021-02-24/share/icons/hicolor/scalable/apps/nix-snowflake.svg
/nix/store/72hvxa4cvlj00ii718nsnj7ii39w6ddm-nixos-icons-2021-02-24/share/icons/hicolor/1024x1024/apps/nix-snowflake.png
/nix/store/72hvxa4cvlj00ii718nsnj7ii39w6ddm-nixos-icons-2021-02-24/share/icons/hicolor/48x48/apps/nix-snowflake.png
/nix/store/72hvxa4cvlj00ii718nsnj7ii39w6ddm-nixos-icons-2021-02-24/share/icons/hicolor/96x96/apps/nix-snowflake.png
/nix/store/72hvxa4cvlj00ii718nsnj7ii39w6ddm-nixos-icons-2021-02-24/share/icons/hicolor/128x128/apps/nix-snowflake.png
/nix/store/72hvxa4cvlj00ii718nsnj7ii39w6ddm-nixos-icons-2021-02-24/share/icons/hicolor/24x24/apps/nix-snowflake.png
/nix/store/72hvxa4cvlj00ii718nsnj7ii39w6ddm-nixos-icons-2021-02-24/share/icons/hicolor/32x32/apps/nix-snowflake.png
/nix/store/72hvxa4cvlj00ii718nsnj7ii39w6ddm-nixos-icons-2021-02-24/share/icons/hicolor/256x256/apps/nix-snowflake.png
/nix/store/72hvxa4cvlj00ii718nsnj7ii39w6ddm-nixos-icons-2021-02-24/share/icons/hicolor/512x512/apps/nix-snowflake.png
/nix/store/72hvxa4cvlj00ii718nsnj7ii39w6ddm-nixos-icons-2021-02-24/share/icons/hicolor/64x64/apps/nix-snowflake.png
/nix/store/72hvxa4cvlj00ii718nsnj7ii39w6ddm-nixos-icons-2021-02-24/share/icons/hicolor/16x16/apps/nix-snowflake.png
/nix/store/72hvxa4cvlj00ii718nsnj7ii39w6ddm-nixos-icons-2021-02-24/share/icons/hicolor/72x72/apps/nix-snowflake.png
```

I think the icons only get installed when documentation is installed, but i have them disabled.

https://github.com/NixOS/nixpkgs/blob/8284fc30c84ea47e63209d1a892aca1dfcd6bdf3/nixos/modules/misc/documentation.nix#L262

I will try to fix it.
