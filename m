From: "ivan770" <ivan770@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `console.earlySetup` emits `setfont: KDFONTOP: Function not implemented` on startup
Date: Tue, 23 Aug 2022 19:05:19 +0000
Message-ID: <188072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/188072
X-GitHub-Login: ivan770
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

```
сер 23 21:35:11 wolfram stage-1-init: [Tue Aug 23 18:34:54 UTC 2022] setfont: KDFONTOP: Function not implemented
-- Boot 739d6e6e4b484ea1a62835b636703731 --
сер 23 21:23:00 wolfram stage-1-init: [Tue Aug 23 18:22:42 UTC 2022] setfont: KDFONTOP: Function not implemented
-- Boot dab0cecee63745dba0bb424c4b491311 --
сер 23 21:09:33 wolfram stage-1-init: [Tue Aug 23 18:09:15 UTC 2022] setfont: KDFONTOP: Function not implemented
-- Boot 95b5bade6f0d42deb05678bf973d82a2 --
сер 23 19:36:41 wolfram stage-1-init: [Tue Aug 23 16:36:23 UTC 2022] setfont: KDFONTOP: Function not implemented
-- Boot f7e0e90ef8484d609250d5c0059775f7 --
сер 23 19:17:43 wolfram stage-1-init: [Tue Aug 23 16:17:26 UTC 2022] setfont: KDFONTOP: Function not implemented
```

### Steps To Reproduce
Activate `console.earlySetup` with every other `console` config value being the default one.

Full configuration is available [here](https://github.com/ivan770/essentia/tree/26822bfa1ec0af18548b156ce7f74cca4416cc0c).

### Expected behavior
There are no errors on startup.

### Metadata

```console
[ivan770@wolfram:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.19.1-xanmod1, NixOS, 22.11 (Raccoon), 22.11.20220819.495b19d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.10.3`
 - channels(ivan770): `"nixpkgs"`
 - channels(root): `""`
 - nixpkgs: `/home/ivan770/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/188072
