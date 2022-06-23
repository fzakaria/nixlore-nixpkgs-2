From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3.pkgs.systemd: Fix compatibility with Python 3.10
Date: Thu, 23 Jun 2022 18:05:31 +0000
Message-ID: <178770.c1164715383@nixpkgs.nixlore.dev>
In-Reply-To: <178770@nixpkgs.nixlore.dev>
References: <178770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178770#issuecomment-1164715383
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Verified that after applying this patch, fail2ban starts without printing the following error on startup:

```
fail2ban.jail[556855]: INFO Creating new jail 'sshd'
fail2ban.jail[556855]: INFO Jail 'sshd' uses systemd {}
fail2ban.jail[556855]: INFO Initiated 'systemd' backend
fail2ban.filter[556855]: INFO   maxLines: 1
fail2ban.transmitter[556855]: WARNING Command ['server-stream', …] has failed. Received SystemError("PY_SSIZE_T_CLEAN macro must be defined for '#' formats")
fail2ban[556855]: ERROR NOK: ("PY_SSIZE_T_CLEAN macro must be defined for '#' formats",)
```
