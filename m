From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opensnitch-ui: fix events table and notifications
Date: Sun, 05 Jun 2022 15:52:14 +0000
Message-ID: <175954.c1146837704@nixpkgs.nixlore.dev>
In-Reply-To: <175954@nixpkgs.nixlore.dev>
References: <175954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175954#issuecomment-1146837704
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Additionally, the IPASN data files were missing from the pyasn's pypy package so lookups weren't being performed. Arch copied them from the github package so I followed their example: https://aur.archlinux.org/cgit/aur.git/tree/PKGBUILD?h=python-pyasn

Hmm. If I'm reading https://github.com/hadiasghari/pyasn#ipasn-data-files correctly these are test resources and sample databases, and it seems they intentionally didn't include them in the python package. On the other hand, opensnitch indeed expects them to be there (https://github.com/evilsocket/opensnitch/commit/42b8774f52c62ce03cdc4463677038b075e7dc8b). I think we should raise this issue upstream (or perhaps the Arch maintainer already did that? I couldn't find it).

Rather than putting it in the `pyasn` package, perhaps we should instead introduce a separate `pyasn-sample-data` package or something like that?
