From: "dwf" <dwf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pianoteq: error fetching trial packages
Date: Mon, 01 May 2023 15:27:03 +0000
Message-ID: <229307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/229307
X-GitHub-Login: dwf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Installing any of the trials (I have not tried the commercial) yields a curl error.

### Steps To Reproduce
Steps to reproduce the behavior:
1. `NIXPKGS_ALLOW_UNFREE=1 nix shell nixpkgs#pianoteq.standard-trial --impure`

### Expected behavior
Be dropped in a nix shell with Pianoteq installed

### Screenshots
```
error: builder for '/nix/store/sq562z4x9xw19w317pn98qagsi0gxcra-pianoteq_linux_trial_v805.7z.drv' failed with exit code 6;
       last 8 log lines:
       > curl: (6) Could not resolve host: null
       > Warning: Problem : timeout. Will retry in 1 seconds. 3 retries left.
       > curl: (6) Could not resolve host: null
       > Warning: Problem : timeout. Will retry in 2 seconds. 2 retries left.
       > curl: (6) Could not resolve host: null
       > Warning: Problem : timeout. Will retry in 4 seconds. 1 retries left.
       > curl: (6) Could not resolve host: null
       >
       For full logs, run 'nix log /nix/store/sq562z4x9xw19w317pn98qagsi0gxcra-pianoteq_linux_trial_v805.7z.drv'.
```
### Additional context
Add any other context about the problem here.

### Notify maintainers

@mausch

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
$ nix-shell -p nix-info --run "nix-info -m"
this path will be fetched (0.00 MiB download, 0.00 MiB unpacked):
  /nix/store/xm7l9m8b693y34cxyha1q6zqmbdzpk3q-nix-info
copying path '/nix/store/xm7l9m8b693y34cxyha1q6zqmbdzpk3q-nix-info' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.106, NixOS, 22.11 (Raccoon)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.1`
 - channels(root): `"home-manager-21.11, nixos-21.11.335883.7adc9c14ec7, nixos-hardware"`
 - channels(dwf): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/229307
