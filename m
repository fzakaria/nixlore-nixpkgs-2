From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Syncthing NixOS module `jq` based config script doesn't merge folders correctly
Date: Fri, 05 May 2023 17:07:08 +0000
Message-ID: <230146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/230146
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

I'm experiencing the issue for a long time now, and it was really hard to spot and debug this issue. I'm talking about this line:

https://github.com/NixOS/nixpkgs/blob/3fbdad0995a8b60df354d459f2334dfe0e0b43bb/nixos/modules/services/networking/syncthing.nix#L59

### Steps To Reproduce

It's kind of hard to give instructions how to reproduce the issue. In my case, whenever the `merge-syncthing-config` dash script runs, every folder I already have configured, fails to update. The whole configuration thus fails to be uploaded to the server. I can inspect the `new_cfg` and the `old_cfg` by editing that dash script, and I can see that I get folders twice in the json arrays. Hence I'm not surprised I see the following error in syncthing's web interface:

![image](https://user-images.githubusercontent.com/10998835/236520656-d4919397-26b5-4dcb-8c88-2dcd3f7d2e3b.png)

### Expected behavior

I expect the merge script to not `POST` a JSON array with no duplicate folders IDs.

### Proposed solution

Transition most of the logic from jq to bash, for easier maintenance, and use `/rest/config/folders` and `/rest/config/devices` API, and use `-X PATCH` when `overrideFolders == false`.

I'm working on a solution at the moment but I'd like to here your comments first.

### Notify maintainers

cc @Lassulus who wrote the original dash script, other people have touched that line ever since, @raindev was the latest.

### Metadata

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.26, NixOS, 23.05 (Stoat), 23.05.20230502.1a411f2`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.3`
 - nixpkgs: `/nix/store/ycwxxfi2yv4nd8y66bxdc8pww9mhjwgj-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/230146
