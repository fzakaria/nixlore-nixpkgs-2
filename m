From: "afreakk" <afreakk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Jami daemon as a service
Date: Sun, 21 Aug 2022 15:27:11 +0000
Message-ID: <166542.c1221567327@nixpkgs.nixlore.dev>
In-Reply-To: <166542@nixpkgs.nixlore.dev>
References: <166542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/166542#issuecomment-1221567327
X-GitHub-Login: afreakk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding jami-daemon to dbus.packages, seems to work fine.
I've got this config at the moment, which causes jami-daemon to be started on demand when I start `jami-qt` 
```
  environment.systemPackages = [ pkgs.jami-client-qt pkgs.jami-daemon ];
  services.dbus.enable = true;
  services.dbus.packages = [ pkgs.jami-daemon ];
  systemd.packages = [ pkgs.jami-daemon ];
```
(Maybe I have more than the minimal necessary things here)

`dbus.service` runs `jamid`, and it knows its in libexec, so that seems correct.
Output of `systemctl status`:
```
 └─session.slice
   ├─dbus.service
   │ └─489656 /nix/store/gydcfdph2ly7ix4f6ci5q2v2q11yd270-jami-daemon-20220726.1515.da8d1da/libexec/jamid


```

So making a module similar to https://github.com/NixOS/nixpkgs/blob/6d5bbc70068b815d855573190f0ed4e6ce83639e/nixos/modules/services/desktops/neard.nix would maybe be a good idea.
