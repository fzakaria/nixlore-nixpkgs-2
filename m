From: "jslight90" <jslight90@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: NixOS guest on VMware ESXi loosing network connection
Date: Sat, 23 Jul 2022 17:39:23 +0000
Message-ID: <182619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/182619
X-GitHub-Login: jslight90
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

If there is no network traffic for a period of time, the network adapter on the NixOS VM will drop out.  Logging into the console and pinging anything will bring it back up.

Keeping a continuous ping running from the VM, or to the VM, keeps the adapter from dropping out.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Boot VM
2. Leave it alone for a while with no network traffic in or out (maybe 10 minutes)

### Expected behavior
Network adapter should stay online.

### Screenshots
![image](https://user-images.githubusercontent.com/10299109/180616441-3e52528f-f15a-4227-b1d0-4e5d39e90c26.png)

### Additional context
This is on NixOS 22.05 with open-vm-tools installed.  Uninstalling open-vm-tools doesn't change anything.

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
![image](https://user-images.githubusercontent.com/10299109/180616549-43180e72-b7a6-4328-8b0a-d82f5a1593a1.png)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/182619
