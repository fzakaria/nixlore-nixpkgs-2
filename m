From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xmlbird: fix build with python 3.8
Date: Sun, 20 Sep 2020 17:00:57 +0000
Message-ID: <98298.c695810176@nixpkgs.nixlore.dev>
In-Reply-To: <98298@nixpkgs.nixlore.dev>
References: <98298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98298#issuecomment-695810176
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It had crossed my mind to consider how we could sandbox `uname`. Or if not sandbox, best-effort spoof it. An `LD_PRELOAD` hack would _work_ but I can't imagine how we'd ensure it's applied universally.

Or simply patch our `glibc`'s `uname` implementation to listen out for a `NIX_SPOOF_UNAME` environment variable we set for sandboxed builds.
