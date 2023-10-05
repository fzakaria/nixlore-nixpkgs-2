From: "twhitehead" <twhitehead@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zoom screen sharing on Gnome wayland
Date: Thu, 05 Oct 2023 19:10:01 +0000
Message-ID: <107233.c1749493388@nixpkgs.nixlore.dev>
In-Reply-To: <107233@nixpkgs.nixlore.dev>
References: <107233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/107233#issuecomment-1749493388
X-GitHub-Login: twhitehead
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I couldn't get it to work under sway. There is a long delay and then it gives you a message about only supporting certain systems.

I switched from pulse to pipewire in hopes that that might help, but it didn't.

I did verify that it works under KDE running in wayland mode though. So at least it seems to be okay with NixOS.

I am wondering if it has something to do with the fact that my user systemd seems to have the kde xdg portal service running and not the wlr roots one that is mentioned in this blog

https://soyuka.me/make-screen-sharing-wayland-sway-work/

```
systemctl --user
```
```
  ...
  plasma-xdg-desktop-portal-kde.service
  wireplumber.service
  xdg-desktop-portal.service
  xdg-document-portal.service
  xdg-permission-store.service
  ...
```
