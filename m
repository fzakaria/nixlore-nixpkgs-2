From: "twz123" <twz123@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: vscodium juggles command line arguments
Date: Fri, 05 Aug 2022 08:26:10 +0000
Message-ID: <185203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/185203
X-GitHub-Login: twz123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Executing `codium --enable-proposed-api GitHub.vscode-pull-request-github .` doesn't have the desired effect. The startup scripts crack the args between the flag and its argument, rendering the CLI flag ineffective.

### Steps To Reproduce

Steps to reproduce the behavior:
```console
❯ codium --enable-proposed-api GitHub.vscode-pull-request-github .
Warning: 'enable-features' is not in the list of known options, but still passed to Electron/Chromium.
Warning: 'ozone-platform' is not in the list of known options, but still passed to Electron/Chromium.

❯ for x in $(pidof codium); do xargs -0 < /proc/$x/cmdline;echo; done | grep GitHub.vscode-pull-request-github
/nix/store/j8z10hxhzp9yanawdf0lj0kq3ad2l6mi-vscodium-1.69.1/lib/vscode/codium --ms-enable-electron-run-as-node --enable-features=UseOzonePlatform --ozone-platform=wayland --enable-proposed-api --enable-crashpad GitHub.vscode-pull-request-github .
```
### Expected behavior

I'd have expected the cmdline to look like this (the flag and its arg are kept together):
```
/nix/store/j8z10hxhzp9yanawdf0lj0kq3ad2l6mi-vscodium-1.69.1/lib/vscode/codium --ms-enable-electron-run-as-node --enable-features=UseOzonePlatform --ozone-platform=wayland --enable-proposed-api GitHub.vscode-pull-request-github --enable-crashpad .
```
### Screenshots

### Additional context

Actually, I'm not sure which script reorders the args. I checked the nixpkgs wrappers, but they don't look suspicious. I suspect something in Electron itself maybe? Maybe somebody has an idea how to workaround this, or where to report an upstream bug?

### Notify maintainers

@Synthetica9
@turion
@bobby285271

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.56, NixOS, 22.05 (Quokka), 22.05.20220724.d1ca40e`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.9.1`
 - nixpkgs: `/nix/store/2xbq6yjs2lf2j0438h162mf66jvg0wyg-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/185203
