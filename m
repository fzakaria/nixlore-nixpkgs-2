From: "someplaceguy" <someplaceguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: When using systemd in initrd, journald's configuration is not respected
Date: Sat, 22 Jul 2023 20:00:11 +0000
Message-ID: <244892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/244892
X-GitHub-Login: someplaceguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

I am using the following configuration options:
```Nix
boot.initrd.systemd.enable = true;
services = {
  journald = {
   extraConfig = ''
     ReadKMsg=false
     ForwardToKMsg=true
     MaxLevelKMsg=debug
     Storage=none
   '';
   forwardToSyslog = false;
   rateLimitBurst = 0;
   rateLimitInterval = "0";
  };
};
````

But apparently, log messages during boot are still stored in the journal rather than being forwarded to `/dev/kmsg`.

### Steps To Reproduce
Steps to reproduce the behavior:

1. Enable the configuration options above
2. Switch to the new configuration and reboot
3. After logging in, run `journalctl -b` and check that messages for this boot are shown even though the journal shouldn't contain any such messages.

### Expected behavior

The journal should not be storing any logs.

### Notify maintainers

cc @ElvishJerricco

---
GitHub: https://github.com/NixOS/nixpkgs/issues/244892
