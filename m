From: "cigrainger" <cigrainger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: yubikey-manager dependency is broken and won't build
Date: Tue, 11 Jan 2022 23:23:26 +0000
Message-ID: <154676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/154676
X-GitHub-Login: cigrainger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
`yubikey-manager` fails to build with the following:
```
error: builder for '/nix/store/jad7ilsxs5393kh0msp91b96i58vblr9-python3.9-yubikey-manager-4.0.7.drv' failed with exit code 1;
       last 10 log lines:
       > Finished executing pipBuildPhase
       > installing
       > Executing pipInstallPhase
       > /build/source/dist /build/source
       > Processing ./yubikey_manager-4.0.7-py3-none-any.whl
       > Requirement already satisfied: pyscard<3.0,>=1.9 in /nix/store/4r3xjl2qjjp771vxf8zh5f8lcb5i07fx-python3.9-pyscard-2.0.2/lib/python3.9/site-packages (from yubikey-manager==4.0.7) (2.0.2)
       > Requirement already satisfied: pyOpenSSL>=0.15.1 in /nix/store/kxm0wp6x06bv3six4vfjh46lz1jnwasd-python3.9-pyopenssl-20.0.1/lib/python3.9/site-packages (from yubikey-manager==4.0.7) (20.0.1)
       > Requirement already satisfied: click<9.0,>=6.0 in /nix/store/nckfzfxmw7ywdzzsp1h06w8k94ryc7m5-python3.9-click-8.0.3/lib/python3.9/site-packages (from yubikey-manager==4.0.7) (8.0.3)
       > ERROR: Could not find a version that satisfies the requirement cryptography<4.0,>=2.1 (from yubikey-manager) (from versions: none)
       > ERROR: No matching distribution found for cryptography<4.0,>=2.1
```
### Steps To Reproduce
Add `yubikey-manager` to your `environment.systemPackages` and try to build (on nixos-unstable).

### Expected behavior
Successful builds.

### Notify maintainers
@benley  @Mic92

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.12, NixOS, 22.05 (Quokka)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.6.0pre20211217_6e6e998`
 - nixpkgs: `/nix/store/bwvj37279glrmh4bipw0lw0dqgsl7gfi-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/154676
