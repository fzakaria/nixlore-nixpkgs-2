From: "Majiir" <Majiir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: syncthing: device names are not properly escaped
Date: Fri, 23 Jun 2023 17:48:49 +0000
Message-ID: <239421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/239421
X-GitHub-Login: Majiir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Configuring `service.syncthing.devices` with special characters (like `'`) causes the Syncthing service to fail:

```
systemd[1]: Starting Syncthing configuration updater...
cg9zpg3j8j0ank9l6skk1swqc9z1ga94-merge-syncthing-config[6402]: /nix/store/cg9zpg3j8j0ank9l6skk1swqc9z1ga94-merge-syncthing-config: 41: Syntax error: Unterminated quoted string
systemd[1]: syncthing-init.service: Main process exited, code=exited, status=2/INVALIDARGUMENT
systemd[1]: syncthing-init.service: Failed with result 'exit-code'.
systemd[1]: Failed to start Syncthing configuration updater.
```

### Steps To Reproduce

```
services.syncthing = {
  enable = true;
  devices."Bob's your uncle".id = "...";
};
```

### Expected behavior

Device names may be any string that Syncthing supports via its UI. Syncthing does support `'`.

### Notify maintainers

(guessing based on `blame`) @ncfavier @bjornfor @Lassulus 

### Metadata

- system: `"armv7l-linux"`
- `Linux 6.1.31, NixOS, 23.05 (Stoat), 23.05.19700101.dirty`
- nixpkgs @ 3a70dd92993182f8e514700ccf5b1ae9fc8a3b8d

---
GitHub: https://github.com/NixOS/nixpkgs/issues/239421
