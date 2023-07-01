From: "Schweber" <Schweber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: brave can't be launched by awesomewm - .brave-wrapped: line 46: exec: cat: not found
Date: Sat, 01 Jul 2023 13:57:40 +0000
Message-ID: <240912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/240912
X-GitHub-Login: Schweber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

I'm using `awesome` with NixOS 23.05 with `brave` in a firejail wrapper.

My other firejail programs like `librewolf` and `telegram-desktop` work fine as autorun programs e.g. with `awful.spawn("telegram-desktop")` but `brave` doesn't launch and posts to the system log

![image](https://github.com/NixOS/nixpkgs/assets/64630479/a50b35cf-058b-4bdc-8343-63efd6469653)

If i run `brave` in the terminal it launches without error though.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install `brave` in `configuration.nix` like this:
```
  security.chromiumSuidSandbox.enable = true;
  programs.firejail.wrappedBinaries = {
    brave = {
      executable = "${pkgs.lib.getBin pkgs.brave}/bin/brave";
      profile = pkgs.writeText "brave.local" ''
        noblacklist ''${DOWNLOADS}
        whitelist ''${DOWNLOADS}
        include brave.profile
      '';
    };
};
```
2. try to launch `brave` with `awesome` e.g. with `awful.spawn`.
3. check the system logs

### Expected behavior
successful launch without errors in the system log.

### Additional context

I reported this issue on [discourse](https://discourse.nixos.org/t/brave-autorun-not-working-brave-wrapped-line-46-exec-cat-not-found/29525) a few days ago but got no solution to this problem.

### Notify maintainers

@uskudnik @rht @JeffLabonte 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.4.0, NixOS, 23.05 (Stoat), 23.05.1471.b72aa95f7f0`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.3`
 - channels(root): `"nixos-23.05"`
 - channels(sperber): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/240912
