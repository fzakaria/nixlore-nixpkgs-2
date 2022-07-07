From: "spacekitteh" <spacekitteh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: xpra service: fails to run
Date: Thu, 07 Jul 2022 06:39:36 +0000
Message-ID: <180435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/180435
X-GitHub-Login: spacekitteh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The xpra service fails to start when launched by systemd:
```bash
-- Boot 7c19fcdc13774640b2327b084f8ba2aa --
Jun 03 13:06:32 obscont display-manager[14304]: Warning: running as root
Jun 03 13:06:32 obscont display-manager[14331]: /bin/sh: line 1: python3.9: command not found
Jun 03 13:06:32 obscont display-manager[14304]: 2022-06-03 13:06:32,263 Error 127 running source script '/etc/profile'
Jun 03 13:06:32 obscont display-manager[14304]: 2022-06-03 13:06:32,315 created tcp socket '0.0.0.0:10000'
Jun 03 13:06:32 obscont display-manager[14304]: xpra initialization error:
Jun 03 13:06:32 obscont display-manager[14304]:  failed to execute xvfb command ['xpra_Xdummy-for-Xpra-S14304', '-config', '/nix/store/fy2jmmps1m7xvg7xvd>
Jun 03 13:06:32 obscont systemd[1]: display-manager.service: Main process exited, code=exited, status=1/FAILURE
Jun 03 13:06:32 obscont systemd[1]: display-manager.service: Failed with result 'exit-code'.
```
However, it works when started manually. This behaviour occurs with both 22.05 and 22.11.

### Notify maintainers
@offline @numinit @mvnetbiz

### Metadata
```console
nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.18.9, NixOS, 22.11 (Raccoon), 22.11pre389776.71a4f0dc3d8`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.9.1`
 - channels(root): `"home-manager, nixos, nixpkgs"`
 - channels(spacekitteh): `"nixpkgs-22.05"`
 - nixpkgs: `/home/spacekitteh/.nix-defexpr/channels/nixpkgs`

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/180435
