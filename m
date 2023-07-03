From: "arashsm79" <arashsm79@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: distrobox: Using the GPU inside the container with `--nvidia` does not work
Date: Mon, 03 Jul 2023 17:25:10 +0000
Message-ID: <241316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/241316
X-GitHub-Login: arashsm79
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
[distrobox](https://github.com/89luca89/distrobox) added the `--nvidia` flag for container creation in [1.5.0](https://github.com/89luca89/distrobox/releases/tag/1.5.0) which allows containers to use the libraries and drivers of the host system for Nvidia GPUs.  (currently distrobox>=1.5.0 needs to be installed from the unstable channel)
However, this option does not seem to work on NixOS. It seems that [distrobox relies on FHS](https://github.com/89luca89/distrobox/blob/40fdc93ff1b5a450abbccdb8503fdc8bd63bd449/distrobox-init#L1053) paths to detect Nvidia files and libraries in order to bind mount them to the container.


### Steps To Reproduce
Steps to reproduce the behavior:
1. Install distrobox (>=1.5.0) on a machine with an Nvidia GPU.
2. Create a container with `--nvidia` flag.
3. The container cannot access the GPU driver files that were installed in the host system.

### Expected behavior
Containers created with the `--nvidia` should be able to leverage Nvidia GPUs without having to install the Nvidia drivers in the container as well.

### Notify maintainers
@AtilaSaraiva

---
GitHub: https://github.com/NixOS/nixpkgs/issues/241316
