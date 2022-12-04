From: "newAM" <newAM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: github-runner: working directory out of memory
Date: Sun, 04 Dec 2022 16:56:23 +0000
Message-ID: <204503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/204503
X-GitHub-Login: newAM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Working with large repositories on low-memory systems (such as aarch64-linux SBCs) can lead to out-of-storage scenarios with the github-runner service because the working directory is set to `/run/` by default [[1]](https://github.com/NixOS/nixpkgs/blob/660e7737851506374da39c0fa550c202c824a17c/nixos/modules/services/continuous-integration/github-runner/service.nix#L9), which is sized to 25% of the system memory by default [[2]](https://github.com/NixOS/nixpkgs/blob/660e7737851506374da39c0fa550c202c824a17c/nixos/modules/tasks/filesystems.nix#L265).

Ideally there can be an option to use storage instead of memory for the working directory.

I'm opening an issue first because I am not sure if there is a way to work around this already; can the `runtimeDir` argument in the service be overridden, or is there another way to change `%t` for this service with a systemd setting?

If there isn't a straightforward solution I can open a PR to add this as an option.

Maintainers: @veehaitch @newam @kfollesdal @aanderse

---
GitHub: https://github.com/NixOS/nixpkgs/issues/204503
