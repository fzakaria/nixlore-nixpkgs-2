From: "PAI5REECHO" <PAI5REECHO@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: espanso missing setxkbmap as a runtime depdency
Date: Fri, 06 May 2022 19:15:48 +0000
Message-ID: <171848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/171848
X-GitHub-Login: PAI5REECHO
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The `espanso` package/NixOS service module is missing `setxkbmap` as a runtime depdency which is causing a lot of log spam

### Steps To Reproduce
Steps to reproduce the behavior:
1. Set `services.espanso.enable = true;`
2. Observe journal logs:
```
unable to retrieve current keyboard layout with 'setxkbmap': No such file or directory (os error 2)
```

### Expected behavior
`setxkbmap` should be provided as a runtime dependency to espanso

### Notify maintainers
@kimat

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.17.1, NixOS, 22.05 (Quokka), 22.05.20220505.c777cdf`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.9.0pre20220505_f4102de`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/171848
