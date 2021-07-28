From: "andrevmatos" <andrevmatos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nvidia_x11: 460.73.01 -> 470.57.02
Date: Wed, 28 Jul 2021 14:02:39 +0000
Message-ID: <130664.c888334916@nixpkgs.nixlore.dev>
In-Reply-To: <130664@nixpkgs.nixlore.dev>
References: <130664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130664#issuecomment-888334916
X-GitHub-Login: andrevmatos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This just broke suspend on systems with `hardware.nvidia.powerManagement.enable = true`
```
...
Jul 28 10:59:56 systemd[1]: Starting NVIDIA system suspend actions...
Jul 28 10:59:56 systemd[3431]: nvidia-suspend.service: Failed to locate executable /nix/store/mxpkr3i8nxhh6vjmlr29hlnmlkda30y4-nvidia-x11-470.57.02-5.13.5/bin/nvidia-sleep.sh: No such file or direct>
Jul 28 10:59:56 systemd[3431]: nvidia-suspend.service: Failed at step EXEC spawning /nix/store/mxpkr3i8nxhh6vjmlr29hlnmlkda30y4-nvidia-x11-470.57.02-5.13.5/bin/nvidia-sleep.sh: No such file or direc>
Jul 28 10:59:56 systemd[1]: Starting Pre-Sleep Actions...
Jul 28 10:59:56 systemd[1]: Starting TLP suspend/resume...
Jul 28 10:59:56 systemd[1]: nvidia-suspend.service: Main process exited, code=exited, status=203/EXEC
Jul 28 10:59:56 systemd[1]: nvidia-suspend.service: Failed with result 'exit-code'.
Jul 28 10:59:56 systemd[1]: Failed to start NVIDIA system suspend actions.
Jul 28 10:59:56 systemd[1]: Dependency failed for Suspend.
Jul 28 10:59:56 systemd[1]: Dependency failed for Suspend.
Jul 28 10:59:56 systemd[1]: suspend.target: Job suspend.target/start failed with result 'dependency'.
```
