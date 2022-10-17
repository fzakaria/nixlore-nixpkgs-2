From: "farnoy" <farnoy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-container: Run containers using unified cgroup hierarchy
Date: Mon, 17 Oct 2022 12:37:23 +0000
Message-ID: <196413.c1280791857@nixpkgs.nixlore.dev>
In-Reply-To: <196413@nixpkgs.nixlore.dev>
References: <196413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/196413#issuecomment-1280791857
X-GitHub-Login: farnoy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is the log from `container@test.service`, using declarative containers:
```
Oct 17 13:54:45 eridanis systemd[1]: Starting Container 'test'...
Oct 17 13:54:46 eridanis container test[88707]: Spawning container test on /var/lib/nixos-containers/test.
Oct 17 13:54:46 eridanis container test[88707]: Press ^] three times within 1s to kill container.
Oct 17 13:54:46 eridanis container test[88707]:
Oct 17 13:54:46 eridanis container test[88707]: <<< NixOS Stage 2 >>>
Oct 17 13:54:46 eridanis container test[88707]:
Oct 17 13:54:46 eridanis container test[88707]: running activation script...
Oct 17 13:54:46 eridanis container test[88707]: setting up /etc...
Oct 17 13:54:46 eridanis container test[88707]: starting systemd...
Oct 17 13:54:46 eridanis container test[88707]: systemd 251.4 running in system mode (+PAM +AUDIT -SELINUX +APPARMOR +IMA +SMACK +SE>
Oct 17 13:54:46 eridanis container test[88707]: Detected virtualization systemd-nspawn.
Oct 17 13:54:46 eridanis container test[88707]: Detected architecture x86-64.
Oct 17 13:54:46 eridanis container test[88707]: Failed to create symlink /sys/fs/cgroup/cpu: Read-only file system
Oct 17 13:54:46 eridanis container test[88707]: Failed to create symlink /sys/fs/cgroup/cpuacct: Read-only file system
Oct 17 13:54:46 eridanis container test[88707]: Failed to create symlink /sys/fs/cgroup/net_cls: Read-only file system
Oct 17 13:54:46 eridanis container test[88707]: Failed to create symlink /sys/fs/cgroup/net_prio: Read-only file system
```
I thought it could be relevant, but after googling around, these seem like errors that happen after systemd decided to use cgroupv1. I'm not sure how to debug its decision to use legacy cgroups inthe first place.
