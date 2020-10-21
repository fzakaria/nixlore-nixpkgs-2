From: "grische" <grische@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Configuring a 16 character long bridge interface name is accepted but the generated systemd netdev unit fails
Date: Wed, 21 Oct 2020 18:56:15 +0000
Message-ID: <101273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101273
X-GitHub-Login: grische
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
When creating an interface with a name with exactly 16 characters, the configuration is accepted but the generated systemd netdev unit fails.

**To Reproduce**
Steps to reproduce the behavior:
1. Create network configuration with an interface name of 16 characters in the configuration.nix
2. Build the configuration (which succeeds)
3. Apply the configuration (which fails)

**Expected behavior**
Throw an error during validation/building

**Screenshots**
```
Oct 21 18:32:18 dummy rfk5zk7vg1v0xnp8lpmc2af9r4hrf1hi-unit-script-abcdef1234567890-netdev-start[24536]: Removing old bridge abcdef1234567890...
Oct 21 18:32:18 dummy rfk5zk7vg1v0xnp8lpmc2af9r4hrf1hi-unit-script-abcdef1234567890-netdev-start[24536]: Adding bridge abcdef1234567890...
Oct 21 18:32:18 dummy rfk5zk7vg1v0xnp8lpmc2af9r4hrf1hi-unit-script-abcdef1234567890-netdev-start[24536]: Error: argument "abcdef1234567890" is wrong: "name" not a valid ifname
Oct 21 18:32:18 dummy systemd[1]: abcdef1234567890-netdev.service: Main process exited, code=exited, status=255/EXCEPTION
Oct 21 18:32:18 dummy wqw2h4is2ll0357vfpl74368xmffqx3v-unit-script-abcdef1234567890-netdev-post-stop[24539]: Cannot find device "abcdef1234567890"
Oct 21 18:32:18 dummy wqw2h4is2ll0357vfpl74368xmffqx3v-unit-script-abcdef1234567890-netdev-post-stop[24539]: Cannot find device "abcdef1234567890"
Oct 21 18:32:18 dummy systemd[1]: abcdef1234567890-netdev.service: Failed with result 'exit-code'.
Oct 21 18:32:18 dummy systemd[1]: Failed to start Bridge Interface abcdef1234567890.
```

The config
```
  networking = {
    hostName = "dummy";

    bridges = {
      "abcdef1234567890" = {
        interfaces = [];
       };
    };
```

**Additional context**

NixOS channel 20.03

---
GitHub: https://github.com/NixOS/nixpkgs/issues/101273
