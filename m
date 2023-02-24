From: "kyonifer" <kyonifer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `firejail` doesn't support setting `firejail.users`.
Date: Fri, 24 Feb 2023 01:23:10 +0000
Message-ID: <217949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/217949
X-GitHub-Login: kyonifer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Due to the suid binary, it is common to run firejail constrained to a single user by setting the [firejail.users](https://man7.org/linux/man-pages/man5/firejail-users.5.html) file. However, setting `/etc/firejail/firejail.users` in nix is ineffective, likely due to the sysconfdir being in the nix store.

As a workaround, one can add the `firejail.users` file to the derivation, e.g.:
```
firejail.overrideAttrs (orig: {
  postInstall = orig.postInstall + ''
    echo "foo" > $out/etc/firejail/firejail.users
  '';
});
```
This works, but patching the package is inconvenient and causes a binary cache miss. It would be better if the config check was ferried out to `/etc`, similar to how firejail honors `.local` files added to `/etc/firejail`.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Add `firejail.users` to `/etc`, for example `environment.etc."firejail/firejail.users".text = ''foo'';`
2. Run firejail as another user

### Expected behavior
Users other than `foo` should be denied utilization of `firejail`.

### Notify maintainers

@raskin
@peterhoeg

### Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.12, NixOS, 23.05 (Stoat), 23.05.20230221.d0d5525`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.2`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/217949
