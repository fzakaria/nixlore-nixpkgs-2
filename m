From: "i-do-cpp" <i-do-cpp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-container: Run containers using unified cgroup hierarchy
Date: Fri, 21 Oct 2022 22:00:12 +0000
Message-ID: <196413.c1287477342@nixpkgs.nixlore.dev>
In-Reply-To: <196413@nixpkgs.nixlore.dev>
References: <196413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/196413#issuecomment-1287477342
X-GitHub-Login: i-do-cpp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

According to https://github.com/systemd/systemd/issues/23961#issuecomment-1179556938, systemd-nspawn tries to detect the systemd-version used in the container by locating a shared library with the version of systemd in the name.

[Here](https://github.com/systemd/systemd/blob/5fb225615bf751b97644bed7aae44f69ba03cc84/src/nspawn/nspawn-util.c#L11) you can see the paths searched. The lookup fails on nix-based containers and systemd-nspawn falls back to legacy cgroups.

You can test this yourself by symlinking `libsystemd-shared-XXX.so` from your Nix store to `/lib/systemd/` in your container.
After restarting, `stat -fc %T /sys/fs/cgroup/` reports `cgroup2fs`.
