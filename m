From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] systemd: Allow setting the transient hostname via DHCP
Date: Sun, 21 Jun 2020 15:02:57 +0000
Message-ID: <91232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91232
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This permits using method_set_hostname but still denies
method_set_static_hostname. As a result DHCP clients can now always set
the transient hostname via the SetHostname method of the D-Bus interface
of systemd-hostnamed (org.freedesktop.hostname1.set-hostname).
If the NixOS option networking.hostName is set to an empty string (or
"localhost") the static hostname (kernel.hostname but NOT /etc/hostname)
will additionally be updated (this is intended).

From "man hostnamectl": The transient hostname is a fallback value
received from network configuration. If a static hostname is set, and is
valid (something other than localhost), then the transient hostname is
not used.

Fix #74847.

Note: It's possible to restrict access to the org.freedesktop.hostname1
interface using Polkit rules.

###### Motivation for this change

Examples
<pre>
[root@quorra:/var/nixpkgs-test]# hostnamectl --pretty

[root@quorra:/var/nixpkgs-test]# hostnamectl --static
quorra

[root@quorra:/var/nixpkgs-test]# hostnamectl --transient
quorra

[root@quorra:/var/nixpkgs-test]# hostnamectl --transient set-hostname nixos
Could not set property: Changing system settings via systemd is not supported on NixOS.

[root@quorra:/var/nixpkgs-test]# # With this PR:

[root@quorra:/var/nixpkgs-test]# hostnamectl --transient set-hostname nixos

[root@quorra:/var/nixpkgs-test]# hostnamectl --pretty

[root@quorra:/var/nixpkgs-test]# hostnamectl --static
quorra

[root@quorra:/var/nixpkgs-test]# hostnamectl --transient
nixos

[root@quorra:/var/nixpkgs-test]# cat /etc/hostname
quorra

[root@quorra:/var/nixpkgs-test]# sysctl kernel.hostname
kernel.hostname = quorra

[root@quorra:/var/nixpkgs-test]# # With an empty hostname (networking.hostName):

[root@quorra:/var/nixpkgs-test]# cat /etc/hostname
cat: /etc/hostname: No such file or directory

[root@quorra:/var/nixpkgs-test]# sysctl kernel.hostname
kernel.hostname = quorra

[root@quorra:/var/nixpkgs-test]# hostnamectl --pretty

[root@quorra:/var/nixpkgs-test]# hostnamectl --static

[root@quorra:/var/nixpkgs-test]# hostnamectl --transient
quorra

[root@quorra:/var/nixpkgs-test]# hostnamectl --transient set-hostname test

[root@quorra:/var/nixpkgs-test]# cat /etc/hostname
cat: /etc/hostname: No such file or directory

[root@quorra:/var/nixpkgs-test]# sysctl kernel.hostname
kernel.hostname = test

[root@quorra:/var/nixpkgs-test]# hostnamectl --pretty

[root@quorra:/var/nixpkgs-test]# hostnamectl --static

[root@quorra:/var/nixpkgs-test]# hostnamectl --transient
test

[root@quorra:/var/nixpkgs-test]# hostname
test

[root@quorra:/var/nixpkgs-test]# hostnamectl --static set-hostname test
Could not set property: Changing system settings via systemd is not supported on NixOS.
</pre>

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/91232
base-commit: 4be4ae71aa6e02194db8538fa11f6f439c89f8b9
