From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: fail2ban cannot find ipset binary
Date: Fri, 23 Apr 2021 13:09:35 +0000
Message-ID: <120338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/120338
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
when configured to use ipset actions fail2ban fails to ban because the action script cannot find the ipset binary.

**To Reproduce**
Steps to reproduce the behavior:
configure fail2ban to use `iptables-ipset-proto6` actions, then cause a ban (eg invalid ssh logins)

**Expected behavior**
iptables rules and ipsets for the ban are created.

**Screenshots**
```
Apr 23 14:52:48 .fail2ban-serve[483822]: fail2ban.actions [483822]: NOTICE [sshd] Restore Ban 135.181.198.14
Apr 23 14:52:48 .fail2ban-serve[483822]: fail2ban.utils [483822]: ERROR 7fe267a803b0 -- exec: ipset create f2b-sshd hash:ip timeout 600
                                         iptables -w -I INPUT -p tcp -m multiport --dports ssh -m set --match-set f2b-sshd src -j REJECT --reject-with icmp-port-unreachable
Apr 23 14:52:48 .fail2ban-serve[483822]: fail2ban.utils [483822]: ERROR 7fe267a803b0 -- stderr: '/nix/store/jdi2v7ir1sr6vp7pc5x0nhb6lpcmg6xg-bash-4.4-p23/bin/sh: ipset: command not found'
Apr 23 14:52:48 .fail2ban-serve[483822]: fail2ban.utils [483822]: ERROR 7fe267a803b0 -- stderr: "iptables v1.8.7 (legacy): Set f2b-sshd doesn't exist."
Apr 23 14:52:48 .fail2ban-serve[483822]: fail2ban.utils [483822]: ERROR 7fe267a803b0 -- stderr: ''
Apr 23 14:52:48 .fail2ban-serve[483822]: fail2ban.utils [483822]: ERROR 7fe267a803b0 -- stderr: "Try `iptables -h' or 'iptables --help' for more information."
Apr 23 14:52:48 .fail2ban-serve[483822]: fail2ban.utils [483822]: ERROR 7fe267a803b0 -- returned 2
Apr 23 14:52:48 .fail2ban-serve[483822]: fail2ban.actions [483822]: ERROR Failed to execute ban jail 'sshd' action 'iptables-ipset-proto6' info 'ActionInfo({'ip': '135.181.198.14', 'family': 'inet4', 'fid': <function Actions.ActionInfo.<lambda> at 0x7fe26761dee0>, 'raw-ticket': <function Actions.ActionInfo.<lambda> at 0x7fe26760c5e0>})': Error starting action Jail('sshd')/iptables-ipset-proto6: 'Script error'
```
**Additional context**

**Notify maintainers**

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.29, NixOS, 21.05pre282878.652749c4ca7 (Okapi)`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.10`
 - channels(root): `"nixos-21.05pre282878.652749c4ca7"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/120338
