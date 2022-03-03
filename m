From: "maydayv7" <maydayv7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/systembus-notify: introduce module
Date: Thu, 03 Mar 2022 04:49:21 +0000
Message-ID: <130003.c1057664032@nixpkgs.nixlore.dev>
In-Reply-To: <130003@nixpkgs.nixlore.dev>
References: <130003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130003#issuecomment-1057664032
X-GitHub-Login: maydayv7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What is the output of `systemctl --user status graphical-session.target` ?

```shellsession
● graphical-session.target - Current graphical user session
     Loaded: loaded (/etc/systemd/user/graphical-session.target; static)
    Drop-In: /nix/store/g04qycaf8nnrxx131nxq61ydbsjsg95g-user-units/graphical-session.target.d
             └─overrides.conf
     Active: active since Thu 2022-03-03 10:16:06 IST; 2min 40s ago
       Docs: man:systemd.special(7)
```

When manually started, it works properly (even notifications pop-up)
```shellsession
$ systemctl --user restart systembus-notify.service
● systembus-notify.service - system bus notification daemon
     Loaded: loaded (/run/current-system/sw/share/systemd/user/systembus-notify.service; linked-runtime; vendor preset: enabled)
     Active: active (running) since Thu 2022-03-03 10:23:09 IST; 1s ago
   Main PID: 19029 (systembus-notif)
      Tasks: 1 (limit: 9169)
     Memory: 636.0K
        CPU: 7ms
     CGroup: /user.slice/user-1000.slice/user@1000.service/background.slice/systembus-notify.service
             └─19029 /nix/store/bc7f7zqvxhisayrjxf2q3ndkhzdaagfp-systembus-notify-1.1/bin/systembus-notify
```

Using 994b3e84bd9c0cb026e446217b410adf131ab2b7
