From: "pasqui23" <pasqui23@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: kernel build fail with no space left on disk,even with more than 500GB+
Date: Fri, 12 Mar 2021 08:44:34 +0000
Message-ID: <116030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/116030
X-GitHub-Login: pasqui23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
```
sudo nixos-rebuild switch                          
building the system configuration...
trace: warning: Option `services.virtualWebcamBackground.outputDev' has no description.
trace: warning: Option `services.virtualWebcamBackground.settings' has no description.
error: --- Error -------------------------------------------------------------- nix
builder for '/nix/store/s7zds0lyqxa830f6xpbg8y0n0bgr8111-linux-5.11.2.drv' failed with exit code 2; last 10 log lines:
  ../drivers/staging/comedi/drivers/ni_mio_cs.c:218:1: fatal error: error writing to /build/cclDw8UE.s: No space left on device
    218 | MODULE_LICENSE("GPL");
        | ^~~~~~~~~~~~~~
  compilation terminated.
  make[5]: *** [../scripts/Makefile.build:279: drivers/staging/comedi/drivers/ni_mio_cs.o] Error 1
  make[4]: *** [../scripts/Makefile.build:496: drivers/staging/comedi/drivers] Error 2
  make[3]: *** [../scripts/Makefile.build:496: drivers/staging/comedi] Error 2
  make[2]: *** [../scripts/Makefile.build:496: drivers/staging] Error 2
  make[1]: *** [/build/linux-5.11.2/Makefile:1800: drivers] Error 2
  make: *** [../Makefile:185: __sub-make] Error 2
note: build failure may have been caused by lack of free disk space
error: --- Error -------------------------------------------------------------- nix
1 dependencies of derivation '/nix/store/vh200k4xgr9h2srcq67xc0yiy78cb4f2-nixos-system-nixos-21.05.20210309.29b0d4d.drv' failed to build


```



**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.99, NixOS, 21.05.20210224.f6b5bfd (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4pre20201205_a5d85d0`
 - channels(root): `""`
 - nixpkgs: `/nix/store/zfmxqr26bm36kmk22x2zsk0qbcd559qs-source`



Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/116030
