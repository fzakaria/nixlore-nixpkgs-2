From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: zabbix.agent2 [packaging request]
Date: Mon, 14 Dec 2020 13:50:21 +0000
Message-ID: <106904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/106904
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**
The `zabbix.agent` source code is written in `c`. As of a few releases ago upstream released an `zabbix.agent2` package to eventually replace `zabbix.agent`. Currently both `agent` and `agent2` are supported.

`agent2` is written in `go`, not `c`. To compile `agent2` a standard [Makefile](https://github.com/zabbix/zabbix/blob/master/src/go/Makefile.am) is provided. [According to upstream](https://github.com/NixOS/nixpkgs/blob/nixos-20.09/pkgs/servers/monitoring/zabbix/agent.nix#L32) the only difference in compiling `agent` and `agent2` is to pass `--enable-agent2` instead of `--enable-agent`:
>  To configure the sources for a Zabbix agent, you may run:
```./configure --enable-agent```
or, for Zabbix agent 2:
```./configure --enable-agent2```

If I modify [our `zabbix.agent` package](https://github.com/NixOS/nixpkgs/blob/nixos-20.09/pkgs/servers/monitoring/zabbix/agent.nix#L21) to pass `--enable-agent2` instead of `--enable-agent` compilation fails, presumably because I'm not utilizing our [go packaging infrastructure](https://nixos.org/manual/nixpkgs/stable/#ssec-go-modules) (which I know nothing about).

Help would be appreciated.

**Metadata**

* homepage URL: https://www.zabbix.com/
* source URL: https://github.com/zabbix/zabbix/blob/master/src/go/Makefile.am
* license: gpl2+
* platforms: unix, linux

ping maintainers @mmahut @PsyanticY  and anyone else who knows anything about `go`.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/106904
