From: "fzakaria" <fzakaria@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Speed up application startup by using `ld.so.cache`
Date: Thu, 03 Apr 2025 16:20:37 +0000
Message-ID: <207061.c2776325774@nixpkgs.nixlore.dev>
In-Reply-To: <207061@nixpkgs.nixlore.dev>
References: <207061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207061#issuecomment-2776325774
X-GitHub-Login: fzakaria
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why? because of latency/bandwidth limit of network? In that case i'd expect some improvements for my external USB based setups too...

Yes latency; I wrote more in depth about it in https://arxiv.org/abs/2211.05118
tl;dr; you have n^2 stat calls to check if a library exists. Each stat call on NFS is a network call.
(Sometimes negative-cached which mitigates it but if not... 💥 )
