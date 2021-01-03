From: "frogamic" <frogamic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: lightdm-mini-greeter not starting none+bspwm session
Date: Sun, 03 Jan 2021 08:45:10 +0000
Message-ID: <108289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108289
X-GitHub-Login: frogamic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
A clear and concise description of what the bug is.

**To Reproduce**
Steps to reproduce the behavior:
1. Set up a brand new NixOS machine (might occur on existing machines too? this is just the context in which I found it)
2. add the following to configuration.nix
```
services.xserver = {
  enable = true;

  displayManager = {
    defaultSession = "none+bspwm";
    lightdm.greeters.mini = {
      enable = true;
      user = "dominic";
      extraConfig = ''
        [greeter]
        show-password-label = false
        invalid-password-text = Access Denied
        show-input-cursor = true
        password-alignment = left
        [greeter-theme]
        font-size = 1em
        background-image = ""
      '';
    };
  };

  windowManager.bspwm = {
    enable = true;
    configFile = "${./bspwmrc}";
    sxhkd.configFile = "${./sxhkdrc}";
  };
};
```
3. Restart `display-manager.service`
4. Attempt to log in.

**Expected behavior**
Lightdm-mini-greeter starts a `none+bspwm` session

**Logs**
```
/var/log/lightdm.conf:
...
[+0.77s] DEBUG: Greeter connected version=1.30.0 api=1 resettable=false
[+0.77s] DEBUG: Greeter start authentication for dominic
[+0.77s] DEBUG: Session pid=19028: Started with service 'lightdm', username 'dominic'
[+0.77s] DEBUG: Session pid=19028: Got 1 message(s) from PAM
[+0.77s] DEBUG: Prompt greeter with 1 message(s)
[+5.33s] DEBUG: Continue authentication
[+5.33s] DEBUG: Session pid=19028: Authentication complete with return value 0: Success
[+5.33s] DEBUG: Authenticate result for user dominic: Success
[+5.33s] DEBUG: User dominic authorized
[+5.33s] DEBUG: Greeter requests default session
[+5.33s] DEBUG: Seat seat0: Failed to find session configuration default
[+5.33s] DEBUG: Seat seat0: Can't find session 'default'
[+7.60s] DEBUG: Seat seat0 changes active session to 2
```

**Additional context**
The same issue happened when trying `xfce+bspwm` too.

**Notify maintainers**
@mnacamura @prikhi 

**Metadata**
the same was occuring under 20.09 too prior to switching to unstable channel.
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.85, NixOS, 21.03pre260232.733e537a8ad (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.10`
 - channels(root): `"nixos-21.03pre260232.733e537a8ad"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/108289
