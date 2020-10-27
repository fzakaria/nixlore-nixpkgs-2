From: "wucke13" <wucke13@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Cinnamon crashes and breaks when launching "Virtual keyboard"
Date: Tue, 27 Oct 2020 22:05:21 +0000
Message-ID: <101881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101881
X-GitHub-Login: wucke13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
When cinnamon is started either via gdm or `exec cinnamon-session-cinnameon` in a `.xinitrc`.
+ Sometimes the desktop icons do load
+ Always a window spawns telling me that I'm in fallback mode
+ no taskbar, no window decorations (hence I think no compositor & window manager)

**To Reproduce**
Here I'm kind of unsure: I deleted all nemo and cinnamon folder in $HOME, .config and .local/share. Still this occurs on all of my machines.
IIRC this first happen when accidentally starting a "virtual keyboard" app

1. Start cinnamon
2. Start "Virtual keyboard"
3. Some cinnamon components crash instantly, the and the behavior is reproducible on further attempts of starting cinnamon

**Expected behavior**
Cinnamon starts and is usable

**Additional context**
Booting into an old generation did not fix this, however, I'm quite unsure what could be the cause of it. This is some log which I could create by running cinnamon from a `.xinitrc`. I'm not sure whether this is related to the issue or not.

relevant `.xinitrc`:
```
exec cinnamon-launcher --debug
```
Output captured (the log is over 2000 lines long, this is from the very end and might be the issue):
```
(nemo-desktop:7615): GLib-CRITICAL **: 22:40:05.139: g_strstr_len: assertion 'haystack != NULL' failed
** Message: 22:40:05.139: nemo-desktop: session is not cinnamon (checked XDG_SESSION_DESKTOP,DESKTOP_SESSION environment variables.) Applying default behavior
cinnamon-session[7339]: DEBUG(+): t+0.70044s: CsmAutostartApp: (pid:7619) done (status:0)
Cjs-Message: 22:40:05.212: JS LOG: About to start Cinnamon
Cjs-Message: 22:40:05.262: JS LOG: [LookingGlass/info] Cinnamon.AppSystem.get_default() started in 48 ms
Cjs-Message: 22:40:05.269: JS LOG: [LookingGlass/info] loading user theme: /run/current-system/sw/share/themes/Mint-Y-Dark/cinnamon/cinnamon.css
Cjs-Message: 22:40:05.282: JS LOG: [LookingGlass/info] added icon directory: /run/current-system/sw/share/themes/Mint-Y-Dark/cinnamon

(cinnamon:7561): Cjs-WARNING **: 22:40:05.283: Some code accessed the property 'BackgroundManager' on the module 'backgroundManager'. That property was defined with 'let' or 'const' inside the module. This was previously supported, but is not correct according to the ES6 standard. Any symbols to be exported from a module must be defined with 'var'. The property access will work as previously for the time being, but please fix your code anyway.
Cinnamon warning: Log level 128: posix_spawn avoided (fd close requested)
cinnamon-session[7339]: DEBUG(+): t+1.18960s: CsmXsmpServer: ice_io_error_handler (0x12ad0e0)
cinnamon-session[7339]: DEBUG(+): t+1.18965s: CsmXSMPClient: IceProcessMessagesIOError on '0x13143b0 [cinnamon 10b8bc0d0be326c08e160383480453759900000073390000]'
cinnamon-session[7339]: DEBUG(+): t+1.18968s: CsmManager: disconnect client
cinnamon-session[7339]: DEBUG(+): t+1.18969s: CsmManager: disconnect client: /org/gnome/SessionManager/Client23
cinnamon-session[7339]: DEBUG(+): t+1.18970s: CsmXSMPClient: getting restart style
cinnamon-session[7339]: DEBUG(+): t+1.18971s: CsmManager: autorestart not set, not restarting application
cinnamon-session[7339]: DEBUG(+): t+1.18972s: CsmStore: Unreffing object: 0x13143b0
cinnamon-session[7339]: DEBUG(+): t+1.18973s: CsmManager: Client removed: /org/gnome/SessionManager/Client23
cinnamon-session[7339]: DEBUG(+): t+1.18983s: CsmManager: disconnect client
cinnamon-session[7339]: DEBUG(+): t+1.18985s: CsmManager: disconnect client: /org/gnome/SessionManager/Client23
cinnamon-session[7339]: DEBUG(+): t+1.18986s: CsmXSMPClient: getting restart style
cinnamon-session[7339]: DEBUG(+): t+1.18987s: CsmManager: autorestart not set, not restarting application
cinnamon-session[7339]: DEBUG(+): t+1.18988s: CsmClient: disposing /org/gnome/SessionManager/Client23
cinnamon-session[7339]: DEBUG(+): t+1.18989s: CsmXSMPClient: xsmp_finalize (0x13143b0 [cinnamon 10b8bc0d0be326c08e160383480453759900000073390000])
Traceback (most recent call last):
  File "/nix/store/jqxihmciar0jcp0bavmnl2w2gvbpliwn-cinnamon-common-4.6.1/bin/.cinnamon-launcher-wrapped", line 72, in <module>
    os.execvp(FALLBACK_COMMAND, (FALLBACK_COMMAND,) + FALLBACK_ARGS)
  File "/nix/store/z65l1jqvxa58zzwwa3bvglb6asj4y8cv-python3-3.8.5/lib/python3.8/os.py", line 568, in execvp
    _execvpe(file, args)
  File "/nix/store/z65l1jqvxa58zzwwa3bvglb6asj4y8cv-python3-3.8.5/lib/python3.8/os.py", line 610, in _execvpe
    raise last_exc
  File "/nix/store/z65l1jqvxa58zzwwa3bvglb6asj4y8cv-python3-3.8.5/lib/python3.8/os.py", line 601, in _execvpe
    exec_func(fullname, *argrest)
FileNotFoundError: [Errno 2] No such file or directory
(II) AIGLX: Suspending AIGLX clients for VT switch
cinnamon-session[7339]: DEBUG(+): t+5.41061s: Starting app: /org/gnome/SessionManager/App2
cinnamon-session[7339]: DEBUG(+): t+5.41068s: CsmAutostartApp: starting cinnamon-screensaver.desktop: command=cinnamon-screensaver startup-id=10b8bc0d0be326c08e160383480454203300000073390001
cinnamon-session[7339]: GLib-DEBUG(+): t+5.41077s: posix_spawn avoided (fd close requested)
cinnamon-session[7339]: DEBUG(+): t+5.41238s: CsmAutostartApp: started pid:7669
cinnamon-session[7339]: WARNING: t+5.71344s: Detected that screensaver has appeared on the bus
```
**Notify maintainers**
@mkg20001 @worldofpeace

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.8.11, NixOS, 20.09beta538.0cfe5377e89 (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.7`
 - channels(root): `"nixos-20.09.1469.13d0c311e3a, nixos-unstable-21.03pre244932.84d74ae9c9c"`
 - channels(wucke13): `"nixos-unstable-21.03pre246062.420f89ceb26, nixpkgs-unstable-19.09pre170896.6e5caa3f8ac, nixos-unstable-small-19.03pre161392.50bb0afa7ce"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/101881
