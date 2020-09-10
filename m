From: "fkarg" <fkarg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: toggldesktop missing qt platform plugin xcb
Date: Thu, 10 Sep 2020 13:23:52 +0000
Message-ID: <97659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/97659
X-GitHub-Login: fkarg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
When starting `toggldesktop` (after installing it locally), it fails with `qt.qpa.plugin: Could not find the Qt platform plugin "xcb" in ""`.


**To Reproduce**
```
$ nix-env -iA nixos.toggldesktop
...
$ toggldesktop
qt.qpa.plugin: Could not find the Qt platform plugin "xcb" in ""
This application failed to start because no Qt platform plugin could be initialized. Reinstalling the application may fix this problem.
```

**Expected behavior**
`toggldesktop` starting.

**Additional context**

If relevant:
```
$ exa -lahF .nix-profile/bin/toggldesktop 
Permissions Size User Date Modified Name
lrwxrwxrwx    81 root  1 Jan  1970  .nix-profile/bin/toggldesktop -> /nix/store/kggsh6zsxn78sfzmvyzf8qmylvbwrmw5-toggldesktop-7.4.231/bin/toggldesktop
```

Attempting to execute it with `nix-shell -p toggldesktop` does not succeed either, due to a build process failing.


**Notify maintainers**: @yegortimoshenko 


**Metadata**
```
$ nix-info -m
 - system: `"x86_64-linux"`
 - host os: `Linux 5.7.10, NixOS, 20.03.2882.51d115ac89d (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.6`
 - channels(root): `"nixos-20.03.2882.51d115ac89d"`
 - channels(fkarg): `"nixos-20.03.2843.14006b724f3, nixpkgs-20.09pre239318.c59ea8b8a0e"`
 - nixpkgs: `/home/fkarg/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/97659
