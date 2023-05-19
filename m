From: "WhiteBlackGoose" <WhiteBlackGoose@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: jdt-language-server crashes on startup
Date: Fri, 19 May 2023 11:54:13 +0000
Message-ID: <232822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/232822
X-GitHub-Login: WhiteBlackGoose
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
`jdt-language-server` unconditionally fails to run, crashing on startup and writing a huge ass exception in the log

### Steps To Reproduce
Steps to reproduce the behavior:
1. `nix shell nixpkgs#jdt-language-server`
2. `jdt-language-server`

Error:
```
Picked up _JAVA_OPTIONS: -Dsun.java2d.uiScale=2
An error has occurred. See the log file
/home/goose/.eclipse/213835391_linux_gtk_x86_64/configuration/1684495124914.log.
```

[**1684495124914.log**](https://github.com/NixOS/nixpkgs/files/11516557/1684495124914.log)


### Expected behavior
It should not crash

### Additional context
Tried with and without `JAVA_HOME` set. It wraps OpenJDK 19 to run, so it should work standalone, however, I'm not a java dev so I don't really know what else to try out

### Notify maintainers

cc @matt-snider 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.2.11, NixOS, 23.05 (Stoat), 23.05.20230417.f00994e`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.3`
 - nixpkgs: `/etc/nix/path/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/232822
