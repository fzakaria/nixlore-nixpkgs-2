From: "st0fm" <st0fm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: TigerVNC: .vncserver-wrapped: couldn't find "xinit" on your PATH.
Date: Fri, 17 May 2024 17:29:12 +0000
Message-ID: <109500.c2118077855@nixpkgs.nixlore.dev>
In-Reply-To: <109500@nixpkgs.nixlore.dev>
References: <109500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/109500#issuecomment-2118077855
X-GitHub-Login: st0fm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just created a systemd service based on the workaround of @typetetris.

```nix
{ pkgs, ... }:
let
  home = "/home/user";
in
{
  environment.systemPackages = [pkgs.xorg.xinit];

  systemd.services.vncserver = {
    enable = true;
    environment = {
      PATH = pkgs.lib.mkForce "/run/wrappers/bin:${home}/.nix-profile/bin:/nix/profile/bin:${home}/.local/state/nix/profile/bin:/etc/profiles/per-user/user/bin:/nix/var/nix/profiles/default/bin:/run/current-system/sw/bin";
    };
    unitConfig = {
      Description = "Remote desktop service (VNC)";
      After = "syslog.target network.target";
    };

    serviceConfig = {
      Type = "simple";
      User = "user";
      WorkingDirectory = "${home}";
      
      ExecStartPre = "/bin/sh -c '${pkgs.tigervnc}/bin/vncserver -kill :1 > /dev/null 2>&1 || :'";
      ExecStart = "${pkgs.xorg.xinit}/bin/xinit ${home}/.vnc/xstartup -- ${pkgs.tigervnc}/bin/Xvnc :1 -interface 127.0.0.1 -rfbauth ${home}/.vnc/passwd";
      ExecStop = "${pkgs.tigervnc}/bin/vncserver -kill :1";

    };

    wantedBy = ["multi-user.target"];

  };
}
```

xstartup
```sh
#!/bin/sh

exec $(realpath $(which i3))
```

Just hard-coded the PATH variable to get it working, not sure if there is a better way.
