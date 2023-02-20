From: "hauleth" <hauleth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Using Ruby `withPackages` disallows usage of built-in Gems
Date: Mon, 20 Feb 2023 15:51:21 +0000
Message-ID: <217327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/217327
X-GitHub-Login: hauleth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

When `ruby.withPackages` is used then one cannot use built-in gems.

### Steps To Reproduce

Run

```
nix-shell -p "ruby_3_1.withPackages (ps: [])" --run "ruby -e 'require \"minitest\"'"
```

### Expected behavior

Above snipped should execute properly and print nothing.

### Additional context

It seems that `GEM_PATH` is overwritten instead of being prefixed with paths to the extra modules.

### Notify maintainers

@vrthra @manveru @marsam

### Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.85, NixOS, 23.05 (Stoat), 23.05.19700101.dirty`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.12.0`
 - channels(root): `"nixos-22.05"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

And

 - system: `"x86_64-darwin"`
 - host os: `Darwin 22.3.0, macOS 10.16`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.11.0`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/217327
