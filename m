From: "joepie91" <joepie91@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: AppStream data missing from Firefox packages
Date: Wed, 04 Jan 2023 23:47:14 +0000
Message-ID: <209116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/209116
X-GitHub-Login: joepie91
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Our Firefox packages do not seem to include AppStream metadata. Upstream [*does* provide this](https://searchfox.org/mozilla-central/source/taskcluster/docker/firefox-flatpak/org.mozilla.firefox.appdata.xml.in), albeit at a strange path, and I've verified that this file is also present in their release tarballs (like [this one](https://releases.mozilla.org/pub/firefox/releases/108.0.1/source/firefox-108.0.1.source.tar.xz)).

We should probably add this to the builds.

### Steps To Reproduce
Steps to reproduce the behavior:

N/A

### Expected behavior
AppStream metadata file should be present in the built derivation, so that it can be picked up by AppStream-consuming tools (such as 'software center' implementations).

### Screenshots
N/A

### Additional context
N/A

### Notify maintainers
@mweinelt 

### Metadata

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.85, NixOS, 22.11 (Raccoon), 22.11.1347.0bf3109eeb6`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.11.1`
 - channels(sven): `""`
 - channels(root): `"nixos-22.11"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/209116
