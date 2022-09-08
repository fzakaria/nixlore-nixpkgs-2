From: "simendsjo" <simendsjo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: JetBrain products cannot start -- "The IDE cannot execute a test script in the directory"
Date: Thu, 08 Sep 2022 19:41:29 +0000
Message-ID: <190316.c1241153644@nixpkgs.nixlore.dev>
In-Reply-To: <190316@nixpkgs.nixlore.dev>
References: <190316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/190316#issuecomment-1241153644
X-GitHub-Login: simendsjo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found a similar issue: https://github.com/netblue30/firejail/issues/3480
The problem was that /home was mounted with noexec (as the error message indicates).
It doesn't look like that is the case here though:

```
$ nix-env -p jetbrains.rider

[nix-shell:~]$ mount | grep -i noexec
none on /run/systemd type tmpfs (rw,nosuid,nodev,noexec,relatime,mode=755)
none on /run/user type tmpfs (rw,nosuid,nodev,noexec,relatime,mode=755)
cgroup2 on /sys/fs/cgroup/unified type cgroup2 (rw,nosuid,nodev,noexec,relatime,nsdelegate)
```
