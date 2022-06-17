From: "alpha-bit" <alpha-bit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: startx display manager does not support autoLogin.
Date: Fri, 17 Jun 2022 23:00:32 +0000
Message-ID: <177924.c1159292572@nixpkgs.nixlore.dev>
In-Reply-To: <177924@nixpkgs.nixlore.dev>
References: <177924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/177924#issuecomment-1159292572
X-GitHub-Login: alpha-bit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

O.o ... "not using a display manager is an esoteric thing" ::: i have no need for one, is the right thing to not use one... :)

I did like that script you wrote... :)
... and it's now working... :) ... thank you... :)

( and how did you make your post colorized? )

## here is my version:

    systemd.defaultUnit = "graphical.target";
    systemd.services.autostartx = {
      enable = true;
      description = "X11 session for <user>";
      after = [ "graphical.target" "systemd-user-sessions.service" ];
      wantedBy = [ "graphical.target" ];
      serviceConfig = {
        # User = "<user you want to run as>";
        User = "r";
        WorkingDirectory = "~";
        PAMName = "login";
        Environment = [
          "XDG_SESSION_TYPE=x11"
        ];
        TTYPath = "/dev/tty7";
        StandardInput = "tty";

        # UnsetEnvironment = "TERM";
            # avoid error from `less'
            # WARNING: terminal is not fully functional

        UtmpIdentifier = "tty7";
        UtmpMode = "user";

        # StandardOutput = "journal";
        StandardOutput = "tty";
          # now i can see with less

        ExecStartPre = "${pkgs.kbd}/bin/chvt 7";

        # ExecStart = "${pkgs.xorg.xinit}/bin/startx";
        ExecStart =
          "/home/r/.xmonad/abxm/lib/shell/bash/service-startx";

        Restart = "always";
        RestartSec = "3";
      };
    };

## and service-startx script:

    xoutput=`startx 2>&1` ;

    ## Maybe view startx output?

    clear ;
    printf "\nView startx output... y  ?  " ;

    read -n1 -t3 a ; echo ;

    [ -z "$a" -o "$a" = y ] &&

      printf %s "$xoutput" | less ;
