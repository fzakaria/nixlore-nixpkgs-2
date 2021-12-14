From: "mawis" <mawis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Zabbix Agent does not work on an IPv6 only system
Date: Tue, 14 Dec 2021 19:46:22 +0000
Message-ID: <150753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/150753
X-GitHub-Login: mawis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I try to setup a NixOS server that will have no IPv4 addresses, because it only provides services through another server that will contain a reverse proxy delegating requests to the IPv6-only server. Still I need to monitor the server for availability and try to use Zabbix for that.

For that I need zabbixAgent to be IPv6 enabled, which can be done using the configure switch `--enable-ipv6`.

Instead on NixOS Zabbix Agent is compiled without support for IPv6:

```
Dec 14 19:31:15 vaal zabbix_agentd[47426]: Starting Zabbix Agent [vaal]. Zabbix 5.0.11 (revision 15ae5548ce).
Dec 14 19:31:15 vaal zabbix_agentd[47426]: Press Ctrl+C to exit.
Dec 14 19:31:15 vaal zabbix_agentd[47426]:  47426:20211214:193115.361 Starting Zabbix Agent [vaal]. Zabbix 5.0.11 (revision 15ae5548ce).
Dec 14 19:31:15 vaal zabbix_agentd[47426]:  47426:20211214:193115.362 **** Enabled features ****
Dec 14 19:31:15 vaal zabbix_agentd[47426]:  47426:20211214:193115.362 IPv6 support:           NO
Dec 14 19:31:15 vaal zabbix_agentd[47426]:  47426:20211214:193115.362 TLS support:           YES
Dec 14 19:31:15 vaal zabbix_agentd[47426]:  47426:20211214:193115.362 **************************
Dec 14 19:31:15 vaal zabbix_agentd[47426]:  47426:20211214:193115.362 using configuration file: /nix/store/d2n91bz58ldji1fllnagdsacqlnvnj5l-zabbix_agent.conf
Dec 14 19:31:15 vaal zabbix_agentd[47426]:  47426:20211214:193115.362 listener failed: incorrect IPv4 address [[::]]
Dec 14 19:31:15 vaal zabbix_agentd[47426]:  47426:20211214:193115.362 Zabbix Agent stopped. Zabbix 5.0.11 (revision 15ae5548ce).
```

### Steps To Reproduce
Steps to reproduce the behavior:
1. Configure `services.zabbixAgent.listen.ip = "[::]";`
2. Start the service
3. Check the logs

### Expected behavior
Zabbix Agent should listen on `[::]:10050`.

### Notify maintainers
@mmahut
@PsyanticY

### Metadata
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.81, NixOS, 21.05.4442.b86b6bc5e75 (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.16`
 - channels(root): `"nixos-21.05.1523.b2f87e0043a"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`


Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/150753
