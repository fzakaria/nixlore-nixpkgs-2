From: "tlpred" <tlpred@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lightdm-mini-greeter not starting none+bspwm session
Date: Fri, 28 Apr 2023 22:35:54 +0000
Message-ID: <108289.c1528162863@nixpkgs.nixlore.dev>
In-Reply-To: <108289@nixpkgs.nixlore.dev>
References: <108289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108289#issuecomment-1528162863
X-GitHub-Login: tlpred
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello,
so the trick with `extraSeatDefaults = ''user-session = ${config.services.xserver.displayManager.defaultSession}'';` doesn't work anymore with tiny and slick greeters. It still logs "Cannot find session 'default'" to logs.

To fight this issue now you need to explicitly create a session, named "default".
```
services.xserver.displayManager = {
      defaultSession = "default";
      session = [
        {
          manage = "desktop";
          name = "default";
          start = ''exec openbox-session'';
        }
      ];
}
```

This ugly fix works for both slick and tiny greeters and openbox session.
