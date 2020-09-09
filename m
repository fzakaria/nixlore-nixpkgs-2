From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/modules: fix systemd start rate-limits
Date: Wed, 09 Sep 2020 17:41:12 +0000
Message-ID: <97512.c689715200@nixpkgs.nixlore.dev>
In-Reply-To: <97512@nixpkgs.nixlore.dev>
References: <97512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97512#issuecomment-689715200
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe that's incorrect: StartLimitInterval is likely still accepted in Service (not 100% sure) but StartLimitIntervalSec is definitely not, at least according to my log lines warning on it (see the commit message and the caddy PR). StartLimitBurst I think *is* accepted there but I was touching the files anyway and it was also moved by upstream, so I fixed it as well. 

Regardless, we were relying on undocumented deprecated behaviour and I wanted to fix all of it now that I noticed it.
