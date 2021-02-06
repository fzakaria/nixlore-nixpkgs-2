From: "thoughtpolice" <thoughtpolice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: openntpd -s flag deprecated: how can I force synchronization ?
Date: Sat, 06 Feb 2021 04:17:06 +0000
Message-ID: <111899.c774395587@nixpkgs.nixlore.dev>
In-Reply-To: <111899@nixpkgs.nixlore.dev>
References: <111899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/111899#issuecomment-774395587
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@teto Sorry for the delay on this. Yes, the documentation should certainly be fixed at the very least, but more broadly I've actually thought of deprecating and removing openntpd anyway, for reasons like this one (the inability to immediately force a synchronization and wait on that to occur also makes `openttpd` an unusable solution for daemons like Ceph or CockroachDB that mandate precise synchronization before startup; letting clock sync occur in the background asynchronously isn't acceptable and it's not possible to paper over this discrepancy in any way, AFAICS.) I think the reality is just that the openntpd project is tailored exclusively for the needs and desires of OpenBSD developers, and its usage on Linux is only "nice to have" due to the work of volunteers making it possible, but it's otherwise not a development priority. So stuff like this (behavioral differences, deprecation of `-s` out of nowhere, etc) is bound to happen due to cultural differences.

Again, sorry for the delay here.
