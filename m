From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: texlive: impure glibc error when building formats
Date: Sun, 07 May 2023 13:18:02 +0000
Message-ID: <230519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/230519
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Regression caused by #227873: on non-NixOS (in my case, Ubuntu 22.04), building the formats causes the following error
```
sh: /lib/x86_64-linux-gnu/libc.so.6: version `GLIBC_ABI_DT_RELR' not found (required by /nix/store/0z5kcds7b6qmm373s3b5w9ykvqbgw87i-glibc-2.37-8/lib/libpthread.so.0)
```

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install nix and nixpkgs on a Ubuntu 22.04
2. Call `texlive.combine` on some custom collection of packages.
3. Alternatively: call `FORCE_SOURCE_DATE=1 TZ= faketime -f '@1980-01-01 00:00:00 x0.001' fmtutil --user --all` (after adjusting `PERL5LIB`, because `fmtutil` is not currently wrapped).

Whereas calling `fmtutil --user --all` seems to work fine, thus it's really the call to `faketime` that messes up things.

### Expected behavior
Formats should build, of course, and there should not be any mention of the impure `/lib`!

### Notify maintainers
@veprbl, also @apfelkuchen6

I don't know how to fix this one!

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.90.1-microsoft-standard-WSL2, Ubuntu, 22.04.2 LTS (Jammy Jellyfish), nobuild`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.3`
 - channels(pmtvlm): `""`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs````

---
GitHub: https://github.com/NixOS/nixpkgs/issues/230519
