From: "snicket2100" <snicket2100@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: lirc: socket activation breaks the first connection
Date: Sun, 16 Apr 2023 16:13:36 +0000
Message-ID: <226499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/226499
X-GitHub-Login: snicket2100
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Due to socket activation, the first connection to the `/run/lirc/lircd` socket reaches void instead of reaching the `lircd` daemon.

### Steps To Reproduce

1. Enable the LIRC service, make sure it's properly configured so that you can test with a remote.

```
  services.lirc.enable = true;
  services.lirc.options = "";
  services.lirc.configs = [
    (builtins.readFile ./some-remote-config)
  ];
  services.lirc.extraArguments = [
    "-d/dev/lirc0"
  ];
```

2. Reboot the machine.
3. Run `nc -U /run/lirc/lircd`, press some buttons on the remote, see no output in the terminal.
4. Kill `nc`.
5. Run `nc -U /run/lirc/lircd` again, press some buttons on the remote, there will be output this time.

### Expected behavior

The first connection established to the `/run/lirc/lircd` socket should work.

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-linux"`
 - host os: `Linux 5.10.176, NixOS, 22.11 (Raccoon), 22.11.20230403.799d153`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.1`
 - channels(root): `"nixos-22.11"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/226499
