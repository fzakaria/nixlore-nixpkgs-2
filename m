From: "nicolaslt" <nicolaslt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nscd/nscnd socket access errors
Date: Fri, 06 Oct 2023 09:17:48 +0000
Message-ID: <259352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/259352
X-GitHub-Login: nicolaslt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Both `nscd` and `nsncd` are failing to create/write/access the socket over at `/var/run/nscd/socket`.

I'm on a fresh `23.05` install.

Relevant `nsncd` logs:
```
Oct 03 12:20:52 niconix nsncd[717]: Oct 03 12:20:52.637 INFO started, handoff_timeout: 3s, worker_count: 8, path: "/var/run/nscd/socket"
Oct 03 12:20:52 niconix nsncd[717]: Error: Read-only file system (os error 30)
```
The `/var/run/nscd` folder does not exist. Creating it and giving permissions (either setting `nscd` as owner, or even going as far as making it world read+write), changes the error slightly:
```
Oct 06 09:57:38 niconix nsncd[1325]: Oct 06 09:57:38.078 INFO started, handoff_timeout: 3s, worker_count: 8, path: "/var/run/nscd/socket"
Oct 06 09:57:38 niconix nsncd[1325]: Error: could not bind to socket
Oct 06 09:57:38 niconix nsncd[1325]: Caused by:
Oct 06 09:57:38 niconix nsncd[1325]:     Read-only file system (os error 30)
```
Side note: I found [this nsncd issue comment](https://github.com/twosigma/nsncd/issues/14#issuecomment-1278935773) that seems to indicate `/var/run` should be a symlink to `/run` but I have no such symlink, and there is contents under `/var/run` for `lightdm` and `NetworkManager` so I'm not sure I'm safe to manually move everything over.

Switching back to `nscd` shows the same type of error happening:

### Steps To Reproduce
Not quite sure at this stage

### Expected behavior
`nscnd` should not fail to manage its socket.

### Screenshots
N/A

### Additional context
Worth pointing out that I fell victim of [this issue](https://github.com/NixOS/nixpkgs/issues/237765). I applied the workaround and reran the script without error eventually. I'm mentioning in case there is a slight chance that the symlink creation not happening could be a side effect of that unexpected initial interruption

### Notify maintainers

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.55, NixOS, 23.05 (Stoat), 23.05.3976.32dcb45f66c0`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.5`
 - channels(root): `"nixos-23.05"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/259352
