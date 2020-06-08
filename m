From: "loewenheim" <loewenheim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nix-shell and lorri interact badly with vulkan-validation-layers
Date: Mon, 08 Jun 2020 16:45:24 +0000
Message-ID: <89816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/89816
X-GitHub-Login: loewenheim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
`nix-shell --pure` and `lorri shell` report `XDG_DATA_DIRS: unbound variable` and fail when `vulkan-validation-layers` is included.

**To Reproduce**
For `nix-shell`: `nix-shell --pure -p vulkan-validation-layers`
For `lorri`:
1. Call `lorri init` in a new directory
2. Add `vulkan-validation-layers` to `shell.nix`
3. Call `lorri shell`

**Expected behavior**
You get an environment in which `vulkan-validation-layers` is active.

**Additional context**
It's probably related to this: https://github.com/NixOS/nixpkgs/blame/b56c66e7e8565b16a4964840ef40243e07f78e84/pkgs/development/tools/vulkan-validation-layers/default.nix#L22-L25

Also see this `lorri` issue: https://github.com/target/lorri/issues/262

**Notify maintainers**
@acowley 

**Metadata**
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.43, NixOS, 20.09pre227577.135073a87b7 (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.5`
 - channels(root): `"home-manager, nixos-20.09pre228622.029a5de0839"`
 - channels(sebastian): `"home-manager"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/89816
