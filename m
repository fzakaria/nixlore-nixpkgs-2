From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: switch-to-configuration tries to stop .mount units and fails
Date: Tue, 11 Jul 2023 00:38:36 +0000
Message-ID: <242737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/242737
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The `switch-to-configuration` script is apparently trying to stop and start
changed .mount units, presumably to cause a `remount`?
If that happens the script fails and the new configuration is not activated.
Worse, the system is left in a broken state with some of the stopped (as part
of the switch) units never restarted.

### Steps To Reproduce
Steps to reproduce the behavior:
1. change the value of `fileSystems."/".fsType`, for example from `ext4` to `auto`.
2. run `nixos-rebuild test`

### Expected behavior
The unit should probably not be stopped and the switch should succeed.

### Screenshots
```
# nixos-rebuild switch
stopping the following units: -.mount
warning: error(s) occurred while switching to the new configuration
```
If using `--target-host` remotely also the SSH connection drops.

### Additional context

NixOS version: 23.05.1194.b6c73c5fe53 (Stoat)

The filesystem entry is:
```
  fileSystems."/" =
    { device = "/dev/main/nixos";
      fsType = "ext4";
    };
```

### Notify maintainers

@dasJ 

cc: @Artturin

---
GitHub: https://github.com/NixOS/nixpkgs/issues/242737
