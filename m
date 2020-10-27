From: "wucke13" <wucke13@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cinnamon crashes and breaks when launching "Virtual keyboard"
Date: Tue, 27 Oct 2020 22:22:03 +0000
Message-ID: <101881.c717575291@nixpkgs.nixlore.dev>
In-Reply-To: <101881@nixpkgs.nixlore.dev>
References: <101881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101881#issuecomment-717575291
X-GitHub-Login: wucke13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@worldofpeace it is broken when started on `.xinitrc` as well, and it used to work in gdm just a day a go as well. Thinking more of the problem, what else can break the startup of cinnamon if all of these are empty/removed:

+ `.cinnamon`
+ `.config/autostart`
+ `.config/cinnamon-session`
+ `.config/nemo`
+ `.local/share/cinnamon/`
+ `.local/share/nemo`

? There must be something in my $HOME which alters the startup procedure of cinnamon to break (otherwise it wouldn't work for you?!) but what can it be?

Edit: I now gathered a more meaningful error:
```
[cinnamon-settings-daemon-smartcard] Failed to start: no suitable smartcard driver could be found
Cinnamon warning: Log level 128: unsetenv() is not thread-safe and should not be used after threads are created
cinnamon-session[25662]: WARNING: t+0.58209s: Failed to start app: Unable to start application: Failed to execute child process “redshift-gtk” (No such file or directory)
Clutter-Message: 23:31:51.387: Sync method: PRESENTATION TIME
Traceback (most recent call last):
  File "/nix/store/zhi3lazzgx3as042ljhlkrcw3b9nrcw5-blueberry-1.3.9/lib/blueberry/.blueberry-obex-agent.py-wrapped", line 29, in <module>
    gi.require_version('Notify', '0.7')
  File "/nix/store/92vw09mbzjik0d42naz6c9fapyz93pqh-python3.8-pygobject-3.36.1/lib/python3.8/site-packages/gi/__init__.py", line 129, in require_version
    raise ValueError('Namespace %s not available' % namespace)
ValueError: Namespace Notify not available
QApplication: invalid style override passed, ignoring it.
    Available styles: Breeze, Windows, Fusion
kdeconnect.core: KdeConnect daemon starting

(nemo-desktop:25928): GLib-CRITICAL **: 23:31:51.499: g_strstr_len: assertion 'haystack != NULL' failed
** Message: 23:31:51.499: nemo-desktop: session is not cinnamon (checked XDG_SESSION_DESKTOP,DESKTOP_SESSION environment variables.) Applying default behavior
kdeconnect.core: onStart
kdeconnect.core: KdeConnect daemon started
kdeconnect.core: Broadcasting identity packet
Cjs-Message: 23:31:51.564: JS LOG: About to start Cinnamon
Cjs-Message: 23:31:51.594: JS LOG: [LookingGlass/info] Cinnamon.AppSystem.get_default() started in 28 ms
Cjs-Message: 23:31:51.602: JS LOG: [LookingGlass/info] loading user theme: /run/current-system/sw/share/themes/Mint-Y-Dark/cinnamon/cinnamon.css
Cjs-Message: 23:31:51.612: JS LOG: [LookingGlass/info] added icon directory: /run/current-system/sw/share/themes/Mint-Y-Dark/cinnamon

(cinnamon:25878): Cjs-WARNING **: 23:31:51.613: Some code accessed the property 'BackgroundManager' on the module 'backgroundManager'. That property was defined with 'let' or 'const' inside the module. This was previously supported, but is not correct according to the ES6 standard. Any symbols to be exported from a module must be defined with 'var'. The property access will work as previously for the time being, but please fix your code anyway.
Cinnamon warning: Log level 128: posix_spawn avoided (fd close requested)
Traceback (most recent call last):
  File "/nix/store/1zxm7y2blxz2k5pgc55ajv3a7wsxajnd-cinnamon-common-4.6.1/bin/.cinnamon-launcher-wrapped", line 72, in <module>
    os.execvp(FALLBACK_COMMAND, (FALLBACK_COMMAND,) + FALLBACK_ARGS)
  File "/nix/store/z65l1jqvxa58zzwwa3bvglb6asj4y8cv-python3-3.8.5/lib/python3.8/os.py", line 568, in execvp
    _execvpe(file, args)
  File "/nix/store/z65l1jqvxa58zzwwa3bvglb6asj4y8cv-python3-3.8.5/lib/python3.8/os.py", line 610, in _execvpe
    raise last_exc
  File "/nix/store/z65l1jqvxa58zzwwa3bvglb6asj4y8cv-python3-3.8.5/lib/python3.8/os.py", line 601, in _execvpe
    exec_func(fullname, *argrest)
FileNotFoundError: [Errno 2] No such file or directory
(II) AIGLX: Suspending AIGLX clients for VT switch
ICE default IO error handler doing an exit(), pid = 25931, errno = 11
xinit: connection to X server lost

waiting for X server to shut down (II) Server terminated successfully (0). Closing log file.
```
Edit 2: Found the remaining part thing:

dconf. After renaming `~/.config/dconf`, cinnamon starts just fine. Holy moly. Running "Virtual keyboard" from the cinnamon menu breaks it immediately, though.
