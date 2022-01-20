From: "Garmelon" <Garmelon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Weird neovim runtimepath for custom runtime
Date: Thu, 20 Jan 2022 17:29:51 +0000
Message-ID: <155914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/155914
X-GitHub-Login: Garmelon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Here https://github.com/NixOS/nixpkgs/blob/b4797eaffc45f360849067549c709295f0c0c1d2/nixos/modules/programs/neovim.nix#L161 the runtimepath is set to `${runtime}/etc`, which means that this example https://github.com/NixOS/nixpkgs/blob/b4797eaffc45f360849067549c709295f0c0c1d2/nixos/modules/programs/neovim.nix#L98 doesn't work since it places the files at `${runtime}/ftplugin/c.vim`, not `${runtime}/etc/ftplugin/c.vim`.

I don't know why the `/etc` is there, so I'm hesitant to submit a PR removing it.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Set `programs.neovim.runtime."ftplugin/c.vim".text` to make some filetype-specific changes
2. `nixos-rebuild switch`
3. Open a c file and observe that the changes from 1. have no effect
4. Instead set `programs.neovim.runtime."etc/ftplugin/c.vim".text`
5. `nixos-rebuild switch`
6. Open a c file and observe that the changes from 4. are now in effect

### Expected behavior
In step 3, the changes from 1 are in effect.

Alternatively, the documentation and example of `programs.neovim.runtime` are updated to clarify this behaviour.

### Additional context
Add any other context about the problem here.

### Notify maintainers
@teto

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.91, NixOS, 22.05 (Quokka)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.5.1`
 - channels(root): `"nixos-22.05pre346004.5aaed40d22f, home-manager"`
 - channels(joscha): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/155914
