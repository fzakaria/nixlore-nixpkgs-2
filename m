From: "kjeremy" <kjeremy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Allow overriding of fetchgit's fetcher attribute
Date: Wed, 23 Aug 2023 14:20:19 +0000
Message-ID: <250988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/250988
X-GitHub-Login: kjeremy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I am running into #179788. The fix in that issue is a one line change to `nix-prefetch-git`. However I cannot figure out how to cleanly apply it without copying all of `pkgs/build-support/fetchgit` nito my tree. Looking at https://github.com/NixOS/nixpkgs/blob/a2eca347ae1e542af3f818274c38305c1e00604c/pkgs/build-support/fetchgit/default.nix#L68 it looks like I could do
```nix
myfetchgit = fetchgit.overrideAttrs(o: {
  fetcher = ./patched/nix-prefix-git
})
```
but that doesn't work.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Attempt to  `fetchgit.overrideAttrs(o: { fetcher = ...})`

### Expected behavior
I would like to override the `fetcher` argument in `fetchgit`.

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
Add any other context about the problem here.

### Notify maintainers

@Atemu

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.45, NixOS, 23.11 (Tapir), 23.11.20230816.caac0eb`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.17.0`
 - channels(root): `"nixos"`
 - channels(jkolb): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/250988
