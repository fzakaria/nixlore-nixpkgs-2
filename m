From: "Sepero" <Sepero@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Sshd Always Killed in Initrd
Date: Fri, 08 Jul 2022 22:00:44 +0000
Message-ID: <180776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/180776
X-GitHub-Login: Sepero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I'm running NixOS unstable. On the page below it says


```
boot.initrd.postMountCommands = ''
      # Stop sshd cleanly before stage 2.
      #
      # If you want to keep it around to debug post-mount SSH issues,
      # run `touch /.keep_sshd` (either from an SSH session or in
      # another initrd hook like preDeviceCommands).
      if ! [ -e /.keep_sshd ]; then
        pkill -x sshd
      fi
    '';
```
https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/system/boot/initrd-ssh.nix


So I put the following code into my configuration, yet initrd sshd continues to be killed during Stage2
```
boot.initrd.preDeviceCommands =
  ''
    touch /.keep_sshd
  '';
```


Note:
I have initrd sshd and the system sshd running on different ports so to not conflict.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/180776
