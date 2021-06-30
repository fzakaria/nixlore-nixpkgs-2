From: "McDutchie" <McDutchie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glibc: Fix _CS_PATH to include default profile
Date: Wed, 30 Jun 2021 15:44:22 +0000
Message-ID: <94937.c871515641@nixpkgs.nixlore.dev>
In-Reply-To: <94937@nixpkgs.nixlore.dev>
References: <94937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94937#issuecomment-871515641
X-GitHub-Login: McDutchie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not sure if /bin and /usr/bin should be removed, due to /bin/sh and /usr/bin/env?

/bin and /usr/bin are unused in NixOS. Those compatibility symlinks are for invoking /bin/sh and /usr/bin/env directly, without searching $PATH, so they're not relevant for a default $PATH search. Their real binaries are in /run/current-system/sw/bin.
