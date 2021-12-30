From: "austinbutler" <austinbutler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: vimPlugins.statix: Duplicated vim plugin
Date: Thu, 30 Dec 2021 23:31:48 +0000
Message-ID: <152828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/152828
X-GitHub-Login: austinbutler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

When adding `vimPlugins.statix` as a `neovim` plugin I get: `ERROR - Duplicated vim plugin: statix`.

### Steps To Reproduce

```nix
{
  home-manager.users.austin = { pkgs, ... }: {
    programs.neovim = {
      enable = true;
      plugins = with pkgs.vimPlugins; [ statix ];
    };
  };
}
```

### Expected behavior

`nixos-rebuild` completes without issue.

### Additional context

I have plenty of other vim plugins added in the exact same manner without issue.

### Notify maintainers

@jlesquembre @figsoda @nerdypepper 

### Metadata

```yaml
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.11, NixOS, 22.05 (Quokka)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.6.0pre20211217_6e6e998`
 - channels(root): `"home-manager, nixos"`
 - channels(austin): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
 ```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/152828
