From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xrootd: fix plugin location using RPATH
Date: Fri, 18 Nov 2022 10:55:33 +0000
Message-ID: <200830.c1319840968@nixpkgs.nixlore.dev>
In-Reply-To: <200830@nixpkgs.nixlore.dev>
References: <200830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200830#issuecomment-1319840968
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see that there are few lines where the xrootd is not in RUNPATH. I wonder which binaries they correspond to.

Perhaps it might be fixed by switching from RUNPATH to a global RPATH by passing a `--disable-new-dtags` compilation flag. Or, a more proper fix would be to ensure that there is no missing entry in RUNPATH.
