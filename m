From: "S-NA" <S-NA@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: startx display manager does not support autoLogin.
Date: Fri, 17 Jun 2022 13:14:16 +0000
Message-ID: <177924.c1158859654@nixpkgs.nixlore.dev>
In-Reply-To: <177924@nixpkgs.nixlore.dev>
References: <177924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/177924#issuecomment-1158859654
X-GitHub-Login: S-NA
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> how can i just run my-startx under my user after booting?

Are you dead set on running it on VT1? The first few VTs have a default getty running and would require some additional work to get X running with the method given below. If not you could use a modified version of the below systemd service.
```nix
  systemd.defaultUnit = "graphical.target";
  systemd.services.autostartx = {
    enable = true;
    description = "X11 session for <user>";
    after = [ "graphical.target" "systemd-user-sessions.service" ];
    wantedBy = [ "graphical.target" ];
    serviceConfig = {
      User = "<user you want to run as>";
      WorkingDirectory = "~";
      PAMName = "login";
      Environment = [ "XDG_SESSION_TYPE=x11" ];
      TTYPath = "/dev/tty8";
      StandardInput = "tty";
      UnsetEnvironment = "TERM";
      UtmpIdentifier = "tty8";
      UtmpMode = "user";
      StandardOutput = "journal";
      ExecStartPre = "${pkgs.kbd}/bin/chvt 8";
      ExecStart = "${pkgs.xorg.xinit}/bin/startx";
      Restart = "always";
      RestartSec = "3";
    };
  };
```
That being said not using a display manager is an esoteric thing to do and things tend to break see #94375 for example. You have to take care to ensure what is typically handled by the display-manger is done by your `.xinitrc`/setup.
