From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: kontact shows up with an empty interface
Date: Sat, 10 Sep 2022 10:12:13 +0000
Message-ID: <190658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/190658
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

After installing `libsForQt5.kontact`, the interface that shows up is completely

### Steps To Reproduce
Steps to reproduce the behavior:
1. Add `libsForQt5.kontact` to systemPackages in `configuration.nix`
2. `sudo nixos-rebuild switch`
3. `kontact`

### Expected behavior

See the standard Kontact interface will all the apps:

![image](https://user-images.githubusercontent.com/2829538/189478570-8c63b296-3e25-4656-8288-cdf506c26de1.png)


### Screenshots

Actual result

![image](https://user-images.githubusercontent.com/2829538/189478595-1ac3a0be-742c-4b7c-89d9-884ed05cce8a.png)


### Additional context

The "Kontact Suite" promises, [according to the KDE wiki](https://kontact.kde.org/), to

> Handle your email, calendar, contacts and other personal data with Kontact. Kontact groups everything together in one place and helps you manage your communications, organize your day and work with your colleagues. Become more productive with Kontact.

That means the package should depend on:

 - kmail
 - kaddressbook
 - korganizer
 - akregator

Additionally, there's a `libsForQt5.kontactinterface` package that has no executable binary yet seems related to `kontact`. What is is for?

### Notify maintainers

@kdepimTeam @HolgerPeters @alyssais @vandenoever @ttuegel 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.64, NixOS, 22.05 (Quokka), 22.05.2889.67e45078141`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.1`
 - channels(root): `"nixos-22.05"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/190658
