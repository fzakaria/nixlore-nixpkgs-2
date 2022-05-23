From: "jessestricker" <jessestricker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nvidia udev process fails
Date: Mon, 23 May 2022 13:33:48 +0000
Message-ID: <165719.c1134687513@nixpkgs.nixlore.dev>
In-Reply-To: <165719@nixpkgs.nixlore.dev>
References: <165719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/165719#issuecomment-1134687513
X-GitHub-Login: jessestricker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also have these warnings when I boot and log into GDM:

(added some whitespace for better reading)

<pre>
May 23 15:10:09 copper systemd-udevd[688]: nvidia:          Process '/nix/store/14lypyys4gfcl982rjddxa6jg7msqz9q-bash-5.1-p16/bin/bash -c 'mknod -m 666 /dev/nvidiactl c 195 255'' failed with exit code 1.
May 23 15:10:10 copper systemd-udevd[688]: card0-DP-1:      Process '/nix/store/14lypyys4gfcl982rjddxa6jg7msqz9q-bash-5.1-p16/bin/bash -c 'mknod -m 666 /dev/nvidia0   c 195 0'    failed with exit code 1.
May 23 15:10:10 copper systemd-udevd[688]: card0:           Process '/nix/store/14lypyys4gfcl982rjddxa6jg7msqz9q-bash-5.1-p16/bin/bash -c 'mknod -m 666 /dev/nvidia0   c 195 0'    failed with exit code 1.
May 23 15:10:10 copper systemd-udevd[688]: card0-HDMI-A-1:  Process '/nix/store/14lypyys4gfcl982rjddxa6jg7msqz9q-bash-5.1-p16/bin/bash -c 'mknod -m 666 /dev/nvidia0   c 195 0'    failed with exit code 1.
May 23 15:10:10 copper systemd-udevd[688]: card0:           Process '/nix/store/14lypyys4gfcl982rjddxa6jg7msqz9q-bash-5.1-p16/bin/bash -c 'mknod -m 666 /dev/nvidia0   c 195 0'    failed with exit code 1.
May 23 15:10:10 copper systemd-udevd[688]: card0-DP-2:      Process '/nix/store/14lypyys4gfcl982rjddxa6jg7msqz9q-bash-5.1-p16/bin/bash -c 'mknod -m 666 /dev/nvidia0   c 195 0'    failed with exit code 1.
May 23 15:10:10 copper systemd-udevd[688]: card0:           Process '/nix/store/14lypyys4gfcl982rjddxa6jg7msqz9q-bash-5.1-p16/bin/bash -c 'mknod -m 666 /dev/nvidia0   c 195 0'    failed with exit code 1.
May 23 15:10:10 copper systemd-udevd[688]: card0-DP-3:      Process '/nix/store/14lypyys4gfcl982rjddxa6jg7msqz9q-bash-5.1-p16/bin/bash -c 'mknod -m 666 /dev/nvidia0   c 195 0'    failed with exit code 1.
May 23 15:10:10 copper systemd-udevd[688]: card0:           Process '/nix/store/14lypyys4gfcl982rjddxa6jg7msqz9q-bash-5.1-p16/bin/bash -c 'mknod -m 666 /dev/nvidia0   c 195 0'    failed with exit code 1.
May 23 15:10:10 copper systemd-udevd[688]: card0-Unknown-1: Process '/nix/store/14lypyys4gfcl982rjddxa6jg7msqz9q-bash-5.1-p16/bin/bash -c 'mknod -m 666 /dev/nvidia0   c 195 0'    failed with exit code 1.
May 23 15:10:10 copper systemd-udevd[688]: card0:           Process '/nix/store/14lypyys4gfcl982rjddxa6jg7msqz9q-bash-5.1-p16/bin/bash -c 'mknod -m 666 /dev/nvidia0   c 195 0'    failed with exit code 1.
May 23 15:10:10 copper systemd-udevd[688]: card0:           Process '/nix/store/14lypyys4gfcl982rjddxa6jg7msqz9q-bash-5.1-p16/bin/bash -c 'mknod -m 666 /dev/nvidia0   c 195 0'    failed with exit code 1.
May 23 15:10:11 copper systemd-udevd[688]: card0:           Process '/nix/store/14lypyys4gfcl982rjddxa6jg7msqz9q-bash-5.1-p16/bin/bash -c 'mknod -m 666 /dev/nvidia0   c 195 0'    failed with exit code 1.
May 23 15:10:11 copper systemd-udevd[688]: card0:           Process '/nix/store/14lypyys4gfcl982rjddxa6jg7msqz9q-bash-5.1-p16/bin/bash -c 'mknod -m 666 /dev/nvidia0   c 195 0'    failed with exit code 1.
May 23 15:10:12 copper systemd-udevd[688]: card0:           Process '/nix/store/14lypyys4gfcl982rjddxa6jg7msqz9q-bash-5.1-p16/bin/bash -c 'mknod -m 666 /dev/nvidia0   c 195 0'    failed with exit code 1.
May 23 15:10:12 copper systemd-udevd[688]: card0:           Process '/nix/store/14lypyys4gfcl982rjddxa6jg7msqz9q-bash-5.1-p16/bin/bash -c 'mknod -m 666 /dev/nvidia0   c 195 0'    failed with exit code 1.
</pre>

Note that those `card0-???-#`, warnings are for the physical sockets on the back of the card which are **not connected** to any monitor. The `card0-Unknown-1` is a USB-C socket.
The connected sockets, `HDMI-0` and `DP-0`, do not generate a warning.

Also note that the first line (beginning with `nvidia: Process...`) is trying to create a different file.

Aside from these warnings, I do not experience any stability or other graphical issues.

My setup:

- X11, GNOME
- NVIDIA RTX 2060 SUPER
- Latest stable proprietary driver
- Latest unstable nixpkgs
- `hardware.nvidia.modesetting.enable = true`
