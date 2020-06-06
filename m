From: "jsravn" <jsravn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: chromium is missing pipewire / #enable-webrtc-pipewire-capturer flag
Date: Sat, 06 Jun 2020 08:05:42 +0000
Message-ID: <89528.c640009559@nixpkgs.nixlore.dev>
In-Reply-To: <89528@nixpkgs.nixlore.dev>
References: <89528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/89528#issuecomment-640009559
X-GitHub-Login: jsravn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@floki yes I did. I'm almost got it working I think. There are a few issues out of the box:

1. google-chrome is missing the pipewire 0.2 runtime dependency, so I added it as (I'm on 20.03 so pkgs.pipewire is 0.2):
```nix
      (google-chrome.overrideAttrs (oldAttrs: rec {
        rpath = makeLibraryPath [ pkgs.pipewire ] + ":" + oldAttrs.rpath;
      }))
```

2. unstable.pipewire service doesn't work - it doesn't seem to be setting up the path correctly. I'm trying to fix this now:

```
Jun 06 08:59:22 thor systemd[1215]: Started Multimedia Service.
Jun 06 08:59:22 thor pipewire[5052]: [E][000000100.218511][daemon-config.c:202 pw_daemon_config_run_commands()] could not run command exec: 'pipewire-media-session': No such file or directory
Jun 06 08:59:22 thor pipewire[5052]: [E][000000100.218527][main.c:123 main()] failed to run config commands: No such file or directory
Jun 06 08:59:22 thor pipewire[5052]: [W][000000100.218565][connection.c:313 prepare_packet()] old version detected
Jun 06 08:59:22 thor systemd[1215]: pipewire.service: Succeeded.
```

```
 systemctl --user cat pipewire.service
# /nix/store/6lmfx1qnx6675xnppfjzlnsippxhnif1-pipewire-0.3.5/lib/systemd/user/pipewire.service
[Unit]
Description=Multimedia Service

# We require pipewire.socket to be active before starting the daemon, because
# while it is possible to use the service without the socket, it is not clear
# why it would be desirable.
#
# A user installing pipewire and doing `systemctl --user start pipewire`
# will not get the socket started, which might be confusing and problematic if
# the server is to be restarted later on, as the client autospawn feature
# might kick in. Also, a start of the socket unit will fail, adding to the
# confusion.
#
# After=pipewire.socket is not needed, as it is already implicit in the
# socket-service relationship, see systemd.socket(5).
Requires=pipewire.socket

[Service]
Type=simple
ExecStart=/nix/store/6lmfx1qnx6675xnppfjzlnsippxhnif1-pipewire-0.3.5/bin/pipewire
Restart=on-failure

[Install]
Also=pipewire.socket
WantedBy=default.target
```

```
# ls /nix/store/6lmfx1qnx6675xnppfjzlnsippxhnif1-pipewire-0.3.5/bin
pipewire                pw-cat  pw-dot   pw-metadata  pw-midiplay    pw-mon   pw-profiler  pw-record    spa-monitor
pipewire-media-session  pw-cli  pw-jack  pw-mididump  pw-midirecord  pw-play  pw-pulse     spa-inspect  
```

My current config on 20.03 looks like:
```nix
    environment.systemPackages = with pkgs; [
      unstable.pipewire
    ];

    # Wayland screen sharing.
    systemd.packages = with pkgs; [ unstable.pipewire ];
    systemd.user.sockets.pipewire.wantedBy = [ "sockets.target" ];
    xdg.portal = {
      enable = true;
      extraPortals = with pkgs; [ my.xdg-desktop-portal-wlr xdg-desktop-portal-gtk ];
      gtkUsePortal = true;
    };
```

Where `my.xdg-desktop-portal-wlr` is the same package that was recently merged.
