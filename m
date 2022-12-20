From: "blargg" <blargg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Cannot get wiki-js git storage working.
Date: Tue, 20 Dec 2022 02:38:55 +0000
Message-ID: <206964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/206964
X-GitHub-Login: blargg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

With a working services.wiki-js config, I'm attempting to use git as a storage medium. This can be done from the admin options. More info about this at https://docs.requarks.io/storage/git

While setting git storage up, I keep running into various issues, like `Error: spawn git ENOENT`, and warnings about read only file systems (on file systems that are not read only).

I wanted to check in and see if anyone has this working (and I just have something weird with my setup) before going into more investigation.

### Steps To Reproduce
Steps to reproduce the behavior:

1. Enable wiki-js
2. Open the admin page, and go to the storage settings.
3. Set the options for the git storage. I created a new github repo, and filled in my user information for the settings.
    1. auth type: ssh
    2. set the repo uri to the one you create
    3. ssh key mode: contents
    4. ssh private key contents: your private key that is registered with github
    5. default author name: your name
    6. default author email: your email
    7. local repo path: `./repo` (I turned off DynamicUser in the wiki-js service config. that might allow this to work, if you can't get any files to write at all, let me know and I can give you the change I made).
    8. Set the storage to bi-directional
4. Click on "Add untracked files"
5. Click on "Force Sync"

This will create the folder for the git repo at `./repo` and add the files for the wiki, but it will not create the git repo and not be able to add and upload the files.

Here are some logs from the journal:
```
Dec 24 06:13:15 server node[13684]: 2022-12-24T06:13:15.610Z [MASTER] info: (STORAGE/GIT) Adding page home.html...
Dec 24 06:13:15 server node[13684]: 2022-12-24T06:13:15.621Z [MASTER] warn: Error: spawn git ENOENT
Dec 24 06:13:15 server node[13684]:     at Process.ChildProcess._handle.onexit (node:internal/child_process:285:19)
Dec 24 06:13:15 server node[13684]:     at onErrorNT (node:internal/child_process:485:16)
Dec 24 06:13:15 server node[13684]:     at processTicksAndRejections (node:internal/process/task_queues:83:21)

```
### Expected behavior
I expect this to create a local repo in the directory from the settings

### Notify maintainers

@Ma27 (or anyone) just let me know if anyone has this working, or if this is a known issue.

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"

 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.83, NixOS, 23.05 (Stoat), 23.05.20221224.d9d66ce`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.12.0`
 - channels(root): `"nixos-22.11pre422248.412b9917cea"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/206964
