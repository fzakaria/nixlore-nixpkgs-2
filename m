From: "pstch" <pstch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/dbus : Restarting the dbus service blocks for +5 seconds, waiting for a timeout on nscd
Date: Thu, 28 May 2020 19:39:41 +0000
Message-ID: <89123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/89123
X-GitHub-Login: pstch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

`systemctl restart dbus` often, but not always, blocks for 5 seconds (sometimes 10).

**To Reproduce**
Steps to reproduce the behavior:
1. `systemctl restart dbus`
2. `systemctl restart dbus`

*WARNING:* Do not run this from a graphical session, on my system it logged me out.

**Expected behavior**

Not blocking for 5 seconds.

**Additional context**

When running dbus-daemon manually, the same behaviour is exhibited (before exiting because of the missing socket). Because of that I was able to `strace` and identify the cause for these 5 second delays:

```
21:20:58 socket(AF_UNIX, SOCK_STREAM|SOCK_CLOEXEC|SOCK_NONBLOCK, 0) = 5
21:20:58 connect(5, {sa_family=AF_UNIX, sun_path="/var/run/nscd/socket"}, 110) = 0
21:20:58 sendto(5, "\2\0\0\0\17\0\0\0\21\0\0\0systemd-timesync\0", 29, MSG_NOSIGNAL, NULL, 0) = 29
21:20:58 poll([{fd=5, events=POLLIN|POLLERR|POLLHUP}], 1, 5000) = 0 (Timeout)
21:21:03 close(5)                       = 0
```

Or:

```
21:25:00 socket(AF_UNIX, SOCK_STREAM|SOCK_CLOEXEC|SOCK_NONBLOCK, 0) = 5
21:25:00 connect(5, {sa_family=AF_UNIX, sun_path="/var/run/nscd/socket"}, 110) = 0
21:25:00 sendto(5, "\2\0\0\0\17\0\0\0\20\0\0\0systemd-network\0", 28, MSG_NOSIGNAL, NULL, 0) = 28
21:25:00 poll([{fd=5, events=POLLIN|POLLERR|POLLHUP}], 1, 5000) = 0 (Timeout)
21:25:05 close(5)                       = 0
```

Full strace from one of the tests : 
[dbus-daemon-strace.txt](https://github.com/NixOS/nixpkgs/files/4697800/dbus-daemon-strace.txt)

**Notify maintainers**

I could not find specific maintainers for this module, so pinging the last committers.

cc @rnhmjoj 
cc @worldofpeace 

**Metadata**

```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.42, NixOS, 20.03.1950.48723f48ab9 (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.4`
 - channels(root): `"nixos-20.03.1950.48723f48ab9"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module: services/system/dbus.nix
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/89123
