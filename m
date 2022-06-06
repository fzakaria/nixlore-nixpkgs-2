From: "mario-kr" <mario-kr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: AdGuardHome settings should have a schema_version
Date: Mon, 06 Jun 2022 14:39:29 +0000
Message-ID: <173938.c1147523609@nixpkgs.nixlore.dev>
In-Reply-To: <173938@nixpkgs.nixlore.dev>
References: <173938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/173938#issuecomment-1147523609
X-GitHub-Login: mario-kr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi,

This is probably also the cause for the checkPhase removing the original `bind_hosts` list?

I made an example yaml, and let the checkPhase command ron through it, here's the diff (right side = original before config check):
```
bind_host: 1.0.0.0                                              bind_host: 1.0.0.0
bind_port: 3000                                                 bind_port: 3000
dns:                                                            dns:
                                                              >   bind_host: 1.2.3.4
  bind_hosts:                                                     bind_hosts:
  - 1.2.3.4                                                   |   - 5.6.7.8
  bootstrap_dns:                                              |   - 10.11.12.13
  - 8.8.8.8                                                   |   bootstrap_dns: 8.8.8.8
  port: 53                                                        port: 53
  querylog_interval: 2160h                                    |
os:                                                           <
  group: ""                                                   <
  rlimit_nofile: 0                                            <
  user: ""                                                    <
schema_version: 12                                            <
```
My immediate asumption would be, that an older schema-check removes `bind_hosts` completely, and a newer one renames or moves the value of `bind_host` into `bind_hosts`
