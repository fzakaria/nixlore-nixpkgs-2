From: "lapp0" <lapp0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Segmentation Fault in webkitgtk-2.36.5 build for 22.05
Date: Sat, 20 Aug 2022 18:09:44 +0000
Message-ID: <185695.c1221378844@nixpkgs.nixlore.dev>
In-Reply-To: <185695@nixpkgs.nixlore.dev>
References: <185695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/185695#issuecomment-1221378844
X-GitHub-Login: lapp0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunatx

I believe it is building a custom webkitgtk because of this part of my configuration.nix:

```
  # make gnome-terminal launch without `dbus-launch gnome-terminal`
  programs.gnome-terminal.enable = true;
  services.dbus = {
    packages = [ pkgs.gnome3.gnome-terminal ];
    enable = true;
  };
```


```
/nix/store/l1s62c01m8wcbrag4h66wgmrk7mdjpdc-webkitgtk-2.36.5.drv
->
/nix/store/q3wx7iykw88rcqfyji08i3m9lqixwfg0-evolution-data-server-3.44.2.drv
->
/nix/store/yc3hwai8yypb6l0x7zxbbwcrldjzsra7-gnome-shell-42.3.1.drv
-> 
/nix/store/vz3g5k42v1bfhvbmgscpgl1j4mkg8ym0-gnome-terminal-3.44.1.drv
-> 
/nix/store/gmm36g6ihci38sfj9ldy1qrli3rj27d6-dbus-1.drv
```
