From: "imatpot" <imatpot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lightdm-mini-greeter not starting none+bspwm session
Date: Sat, 09 Jan 2021 14:54:50 +0000
Message-ID: <108289.c757275846@nixpkgs.nixlore.dev>
In-Reply-To: <108289@nixpkgs.nixlore.dev>
References: <108289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108289#issuecomment-757275846
X-GitHub-Login: imatpot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have the same issue on NixOS 20.09 but with lightdm-tiny-greeter

```
/var/log/lightdm/lightdm.log
...
[+0.61s] DEBUG: Greeter connected version=1.30.0 api=1 resettable=false
[+0.61s] DEBUG: Greeter start authentication
[+0.61s] DEBUG: Session pid=1003: Started with service 'lightdm', username '(null)'
[+0.62s] DEBUG: Session pid=1003: Got 1 message(s) from PAM
[+0.62s] DEBUG: Prompt greeter with 1 message(s)
[+2.92s] DEBUG: Continue authentication
[+2.92s] DEBUG: Session pid=1003: Got 1 message(s) from PAM
[+2.92s] DEBUG: Prompt greeter with 1 message(s)
[+4.13s] DEBUG: Continue authentication
[+4.14s] DEBUG: Session pid=1003: Authentication complete with return value 0: Success
[+4.14s] DEBUG: Authenticate result for user mladen: Success
[+4.14s] DEBUG: User mladen authorized
[+4.14s] DEBUG: Greeter requests session default
[+4.14s] DEBUG: Seat seat0: Failed to find session configuration default
[+4.14s] DEBUG: Seat seat0: Can't find session 'default'
```

with this config: 

```nix
services.xserver = {
  displayManager = {
    defaultSession = "none+bspwm";
    lightdm.greeters.tiny.enable = true;
  };

  windowManager.bspwm = {
    enable = true;
    configFile = "${./bspwmrc}";
    sxhkd.configFile = "${./sxhkdrc}";
  };
};
```

However, other greeters - such as mini - actually *do* work properly and request the session `none+bspwm`. Relevant config is basically identical (except the greeter ofc):

```nix
services.xserver = {
  displayManager = {
    defaultSession = "none+bspwm";
    lightdm.greeters.mini = {
      enable = true;
      user = "mladen";
    };
  };

  windowManager.bspwm = {
    enable = true;
    configFile = "${./bspwmrc}";
    sxhkd.configFile = "${./sxhkdrc}";
  };
};
```

Metadata:

 - system: `"x86_64-linux"`
 - host os: `Linux 5.9.16, NixOS, 20.09.2497.4a75ca4a4e7 (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.9`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
