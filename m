From: "greydot" <greydot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Librewolf build is broken
Date: Sun, 15 May 2022 10:07:08 +0000
Message-ID: <173129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/173129
X-GitHub-Login: greydot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce
Steps to reproduce the behavior:
1. build librewolf from nixpkgs master

### Build log
```
make[2]: Entering directory '/build/firefox-100.0/mozobj'
make[3]: Entering directory '/build/firefox-100.0/mozobj/tools/quitter'
Packaging quitter@mozilla.org.xpi...
/build/firefox-100.0/mozobj/_virtualenvs/build/bin/python -m mozbuild.action.zip -C ../../dist/xpi-stage/quitter ../quitter@mozilla.org.xpi '*'
BUILDTASK {"argv": ["/build/firefox-100.0/python/mozbuild/mozbuild/action/zip.py", "-C", "../../dist/xpi-stage/quitter", "../quitter@mozilla.org.xpi", "*"], "start": 1652608922.7600312, "end": 1652608922.7619143, "context": null}
make[3]: Leaving directory '/build/firefox-100.0/mozobj/tools/quitter'
make[3]: Entering directory '/build/firefox-100.0/mozobj/browser/app'
make[3]: Nothing to be done for 'tools'.
make[3]: Leaving directory '/build/firefox-100.0/mozobj/browser/app'
make[2]: Leaving directory '/build/firefox-100.0/mozobj'
make[1]: Leaving directory '/build/firefox-100.0/mozobj'
buildPhase completed in 7 minutes 56 seconds
glibPreInstallPhase
installing
Running "pip check" to verify compatibility between the system Python and the "mach" site.
WARNING: The directory '/homeless-shelter/.cache/pip' or its parent directory is not owned or is not writable by the current user. The cache has been disabled. Check the permissions and owner of that directory. If executing pip with sudo, you should use sudo's -H flag.
 0:00.38(B /nix/store/x7sxk4xww4xczsjrmz0xwnimsp9ifdvg-gnumake-4.3/bin/make -C . -j64 -s -w buildsymbols(B(B
cp: missing destination file operand after '/nix/store/8x6m9ychrwwgdaj5rs5ynjppd179dl5y-librewolf-unwrapped-100.0-3-symbols/'
Try 'cp --help' for more information.
error: builder for '/nix/store/wq77wmqfkvhxq9md1494mzb2c0ifxm4f-librewolf-unwrapped-100.0-3.drv' failed with exit code 1

```

### Additional context
Add any other context about the problem here.

### Notify maintainers
@squalus 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
 - system: `"x86_64-linux"`
 - host os: `Linux 5.17.7, NixOS, 22.05 (Quokka), 22.05pre-git`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.0`
 - channels(void): `""`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/173129
