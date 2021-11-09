From: "basvandijk" <basvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] djbdns: fix crash due to data ulimit
Date: Tue, 09 Nov 2021 17:40:41 +0000
Message-ID: <145093.rc745858766@nixpkgs.nixlore.dev>
In-Reply-To: <145093.rc745659353@nixpkgs.nixlore.dev>
References: <145093@nixpkgs.nixlore.dev> <145093.rc745659353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145093#discussion_r745858766
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/djbdns/softlimit.patch b/pkgs/tools/networking/djbdns/softlimit.patch
> @@ -0,0 +1,12 @@
> [...]
> +
> +   start("run");
> +   outs("#!/bin/sh\nexec 2>&1\nexec envuidgid "); outs(user);
> +-  outs(" envdir ./env softlimit -d300000 ");
> ++  outs(" envdir ./env softlimit -d4500000 ");
> +   outs(auto_home); outs("/bin/tinydns\n");
> +   finish();
> +   perm(0755);

Done. Thanks.
