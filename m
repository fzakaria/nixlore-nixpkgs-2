From: "alpha-bit" <alpha-bit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: startx display manager does not support autoLogin.
Date: Sat, 18 Jun 2022 16:46:30 +0000
Message-ID: <177924.c1159513607@nixpkgs.nixlore.dev>
In-Reply-To: <177924@nixpkgs.nixlore.dev>
References: <177924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/177924#issuecomment-1159513607
X-GitHub-Login: alpha-bit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You are right startx.enable must be true, or at least the keyboard will not work (: as i mentioned in the previous post :)

... while "should also support" ::: does not mean it must.

... and using services.getty.autologinUser = "alpha-bit";
leaves all other consoles also open ::: as has been also mentioned... twice. third now... :)

you should read the thread... :)

I'm quite happy with the service.autostartx approach suggested by S-NA.

Is even better than having it at tty1.

Is the (missing) way to have an startx + autologin + relooped ::: because is ridiculous to have a lighdm for not to use it, and bump into user logins... o.O?... for my personal single-user machine i use xtrlock-pam at xmonad startup to enter the password... o.O?... only logging off it when wanting to fully reload the xmonad session that i develop and recompile often... o.O?... no time waste with unneeded display managers... :)

### I still would rather have a aditional option for this, like:

    ...displayManager.startxdm = {
      enable = true;
        # while requiring
            # displayManager.autoLogin.enable = true;
            # displayManager.autoLogin.user = "user";

        tty = "7";
        xinitrc = "# would be nice, for this service only, different than the mentioned bellow";
        postStartx = "sh for me to less the output (maybe from the log file)";
     };

### ... and would also be nice the:

    ...displayManager.startx.xinitrc = "this could be implemented already";
