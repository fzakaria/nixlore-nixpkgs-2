From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] networking/nftables: add .tables property and disable ruleset flushing by default
Date: Wed, 28 Dec 2022 01:53:10 +0000
Message-ID: <207758.c1366308610@nixpkgs.nixlore.dev>
In-Reply-To: <207758@nixpkgs.nixlore.dev>
References: <207758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207758#issuecomment-1366308610
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We may also disable flushing in execStop to fix #207058.

There appears to have been a systemd bug https://github.com/systemd/systemd/issues/11238 and it's no longer occuring

`  nftables.service                                                            loaded active     exited    nftables firewall
` (after failed reload)


What I've added is that if flushRuleset is set to false, then the service will only remove tables it created, but this may be undesired. Opinions?
