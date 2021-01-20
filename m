From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opensmtpd: 6.7.1p1 -> 6.8.0p2
Date: Wed, 20 Jan 2021 05:34:16 +0000
Message-ID: <109628.c763345931@nixpkgs.nixlore.dev>
In-Reply-To: <109628@nixpkgs.nixlore.dev>
References: <109628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109628#issuecomment-763345931
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The CVEs look to me like, while they may be problematic in certain limited scenarios, are not worth the backwards-compatibility breakage of backporting the update to stable wholesale (OpenSMTPD regularly changes behavior in point-releases, though in this specific case I can't say for sure that it did).

So overall I'd say if someone can make the effort of figuring out which patches to use to fix just the CVEs it'd definitely be worth a merge, but backporting the whole update sounds like a negative to me, though a tiny one as they are still CVEs. (My opinion being based on the fact that they appear to “only” be DoS vulns that trigger only on some specific non-default configurations)
