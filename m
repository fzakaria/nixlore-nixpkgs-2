From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: disable NSCD when DNSSEC validation is disabled in timesyncd
Date: Wed, 20 Dec 2023 18:12:12 +0000
Message-ID: <239201.c1864919114@nixpkgs.nixlore.dev>
In-Reply-To: <239201@nixpkgs.nixlore.dev>
References: <239201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239201#issuecomment-1864919114
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I successfully ran the test (again), and ensured it (still) fails (as expected) if the patch and `LD_LIBRARY_PATH` override are not present.

I did notice it also succeeds eventually with *just* `LD_LIBRARY_PATH` being set in the module system (I assume that's the nscd fallback after some timeout logic kicking in), but I still think having the patch is cleaner.

We know it can't work over nscd protocol in these cases, so we should disable it explicitly, rather than relying on that fallback-after-timeout behaviour in glibc.
