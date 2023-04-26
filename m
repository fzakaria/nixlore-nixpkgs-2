From: "ThibaultLemaire" <ThibaultLemaire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: SIGSEGV in digiKam 7.9.0
Date: Wed, 26 Apr 2023 19:48:04 +0000
Message-ID: <228380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/228380
X-GitHub-Login: ThibaultLemaire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

I have recently noticed digiKam crashing. Did a sysupgrade to confirm.

It (at least) crashes when trying to save a face tag, but also simply displaying `--help` or `--version` (which is worrying)

### Steps To Reproduce
Steps to reproduce the behavior:
```fish
❯ digikam --version
digikam 7.9.0
fish: Job 1, 'digikam --version' terminated by signal SIGSEGV (Address boundary error)
```
### Expected behavior

No crash :slightly_smiling_face:

### Additional context

Apparently this has not always been the case, I have two other versions of digiKam 7.9.0 on my system from previous generations, one of which does not segfault:
```console
❯ /nix/store/cx88i17h9pf9baigv732znslwsldyxiz-digikam-7.9.0/bin/digikam --version # current
digikam 7.9.0
fish: Job 1, '/nix/store/cx88i17h9pf9baigv732…' terminated by signal SIGSEGV (Address boundary error)

❯ /nix/store/056pi3s2samjj065prdgqfcmiffix190-digikam-7.9.0/bin/digikam --version
digikam 7.9.0
fish: Job 1, '/nix/store/056pi3s2samjj065prdg…' terminated by signal SIGSEGV (Address boundary error)

❯ /nix/store/c05y2qz0bij8q4z70kqb2b732hd9lr7l-digikam-7.9.0/bin/digikam --version
digikam 7.9.0
```
### Notify maintainers

@Atemu @fabianhjr you have [the last commit which touched this derivation](https://github.com/NixOS/nixpkgs/commit/9bd2506458ea053ccbcde6e622d7cec9993d8f36#diff-bb3b83931cb4e07cdf709889f356a83bd63731c26c558506390671b3c42e68b0L27), which happened post update to 7.9.0

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.25-xanmod1, NixOS, 23.05 (Stoat), 23.05pre477241.c8018361fa1`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.3`
 - channels(root): `"home-manager, nixos"`
 - channels(user): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/228380
