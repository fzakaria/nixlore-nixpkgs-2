From: "jD91mZM2" <jD91mZM2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: xdg user directories not working by default
Date: Wed, 12 Aug 2020 20:26:31 +0000
Message-ID: <95276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/95276
X-GitHub-Login: jD91mZM2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

When trying to share an XDG directory with flatpak, most of them don't work. Running `--filesystem=xdg-documents` has no effect on my system.

I traced it back to their code, and they use the function `g_get_user_special_dir` which does not work on a NixOS system.

**To Reproduce**

Steps to reproduce the behavior:

Try running the following rust code:

```rust
fn main() {
    println!("{:?}", glib::get_user_special_dir(glib::UserDirectory::Documents));
}
```

it should print `Some("/home/user/Documents")` or wherever your documents directory is, but it prints `None`.

Quick and dirty fix:

```nix
services.xserver.displayManager.sessionCommands = ''
  // Makes glib function `g_get_user_special_dir` work
  ${pkgs.xdg-user-dirs}/bin/xdg-user-dirs-update
'';
```

**Expected behavior**

I'd expect NixOS to run `xdg-user-dirs-update` out of the box, or at least have some option for it.

**Metadata**

```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.7.10, NixOS, 20.09.20200725.ecafef0 (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4pre20200721_ff314f1`
 - channels(user): `""`
 - channels(root): `"nixos-20.09pre236721.840c782d507"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

## Feature or bug?

I noticed that home-manager has `xdg.userDirs.enable` in their configuration. Is this not a bug in nixpkgs, perhaps, but rather left to the user's home management system?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/95276
