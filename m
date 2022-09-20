From: "ctheune" <ctheune@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: zoneminder is saving store paths in the config database
Date: Tue, 20 Sep 2022 14:06:28 +0000
Message-ID: <192082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/192082
X-GitHub-Login: ctheune
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Zoneminder places the paths to ffmpeg and it's font (in the shared location) in the database, likely upon first start and then breaks when the store gets replaced. I think this needs to be handled in a way that provides a stable place (possibly in /run) and populates the database with the proper location and re-creates the necessary files upon restart.

### Steps To Reproduce
Steps to reproduce the behavior:
1. install
2. check the options UI and see the absolute paths for ffmpeg and the default font

### Expected behavior

Do not break on store garbage collection.

### Notify maintainers

No maintainer registered. The last ones to touch were @mkg20001 @FliegendeWurst and @ryantm, but I'd be willing to work on a fix myself if I get someone to review the PR.

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.136, NixOS, 22.05 (Quokka), 22.05.2229.847c6824`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.1`
 - channels(root): `"next, nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/192082
