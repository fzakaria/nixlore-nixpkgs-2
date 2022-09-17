From: "ngkz" <ngkz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: profiles/hardened: combination of greetd and scudo memory allocator causes slowdown
Date: Sat, 17 Sep 2022 02:37:38 +0000
Message-ID: <191589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/191589
X-GitHub-Login: ngkz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
greetd with scudo memory allocator causes a significant delay (around 25s on my system) when login, logout, shutdown, and reboot.  No slowdown when `environment.memoryAllocator.provider` is `"libc"`.

### Steps To Reproduce
Steps to reproduce the behavior:
1. import hardened profile and enable greetd
```
  services.greetd = {
    enable = true;
    settings = {
      default_session = {
        command = "${pkgs.greetd.greetd}/bin/agreety";
        user = "greeter";
      };
    };
  };
```
2. logging in to a session with greetd, logging out from the session, or shutdown/reboot the system.
3. greetd eats 100% of CPU core and causes a significant delay

### Expected behavior
greetd does not cause slowdown

### Notify maintainers

greetd: @queezle42
hardened.nix: @joachifm @emilazy

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.64-hardened1, NixOS, 22.05 (Quokka), 22.05.20220909.45b56b5`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.1`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/191589
