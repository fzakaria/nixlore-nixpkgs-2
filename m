From: "pca006132" <pca006132@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: wrong NVM checksum for I219-V ethernet controller
Date: Sun, 20 Nov 2022 17:57:06 +0000
Message-ID: <202067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/202067
X-GitHub-Login: pca006132
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

My motherboard (a cheap B660M motherboard from MSI) uses Intel's I219-V (rev 11) Ethernet controller, which is controlled by the e1000e driver. However, the kernel driver reports "The NVM Checksum Is Not Valid", similar to the post in https://unix.stackexchange.com/questions/294753/intel-ethernet-connection-i219-v-not-working-under-linux-on-an-asuspro-b-laptop

### Steps To Reproduce
Steps to reproduce the behavior:
1. Get a motherboard with I219-V Ethernet controller.
2. Run the installer on it and boot.

### Expected behavior
There should be Ethernet connection detected.

### Additional context

From the post mentioned above, one possible fix is to comment out the checksum validation in the kernel driver. In fact, from https://bugs.launchpad.net/ubuntu/+source/linux/+bug/1936998 it seems that the checksum validation is not really needed because the driver can no longer write back a correct checksum to it due to security reasons.

I tried using the patch and indeed that fixes the issue and I can have access to Ethernet. This issue is annoying because the Ethernet controller is the only controller on my motherboard, I have no WiFi modules or external Ethernet controllers around. I have to patch the kernel and compile the installer on another machine (because this too is broken in other distribution, e.g. Ubuntu 22.10 Desktop).

The exact patch I used: https://gist.github.com/pca006132/a32913653e360a718de8cf9906c50f0e
```nix
  boot.kernelPatches = [
    {
      name = "e1000e-bypass-checksum";
      patch = builtins.fetchurl {
        url = "https://gist.githubusercontent.com/pca006132/a32913653e360a718de8cf9906c50f0e/raw/2a74f266a8eb0693e09290c507a40a59dba72334/e1000e.diff";
        sha256 = "1ia27szwk099jrpq06d242kfs903dcq4bdv2k1vqcnlrr9wss69q";
      };
    }
  ];
```
### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.0.7-xanmod1, NixOS, 22.05 (Quokka), 22.05.4270.b68a6a27adb`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.1`
 - channels(root): `"nixos-22.05, nixpkgs-unstable"`
 - channels(pca006132): `"home-manager-22.05.tar.gz, nixpkgs-22.05, nixpkgs-unstable"`
 - nixpkgs: `/home/pca006132/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/202067
