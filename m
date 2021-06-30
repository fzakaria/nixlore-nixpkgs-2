From: "htower" <htower@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: zabbix.agent2: Collecting custom metrics with using 'UserParameter' does not work
Date: Wed, 30 Jun 2021 05:41:14 +0000
Message-ID: <128734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/128734
X-GitHub-Login: htower
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Collecting custom metrics with using `UserParameter` does not work for zabbix.agent2.

**To Reproduce**
Steps to reproduce the behavior:
1. Add some custom `UserParameter` to agent's config:
```
services.zabbixAgent = {
  enable = true;
  server = "example.com";
  package = pkgs.zabbix.agent2;
  openFirewall = true;
  settings = {
    UserParameter = "test,uname"; 
  };
}
```
3. In the Zabbix web interface, add the corresponding data item (or dicovery rule) to the template used by our node.
3. Try to execute it (in the Zabbix web interface): "Test" button -> "Get value and test" button.
4. We get an error (in the Zabbix web interface): `Cannot execute command: exec: "sh": executable file not found in $PATH`.

**Expected behavior**
Normal execution of commands specified with `UserParameter`.

**Additional context**
`UserParameter` values are processed here:
https://git.zabbix.com/projects/ZBX/repos/zabbix/browse/src/go/internal/agent/plugin_userparameter.go#117

And the actual command call is performed here:
https://git.zabbix.com/projects/ZBX/repos/zabbix/browse/src/go/pkg/zbxcmd/zbxcmd_nix.go#36

**Notify maintainers**
@aanderse

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.45, NixOS, 21.05.1240.71326cd12dd (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.12`
 - channels(root): `"nixos-21.05.1240.71326cd12dd"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

<!--
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```
-->

---
GitHub: https://github.com/NixOS/nixpkgs/issues/128734
