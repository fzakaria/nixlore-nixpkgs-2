From: "bmwiedemann" <bmwiedemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: provide a deterministically built gcc
Date: Sun, 07 Mar 2021 06:04:29 +0000
Message-ID: <112928.c792223682@nixpkgs.nixlore.dev>
In-Reply-To: <112928@nixpkgs.nixlore.dev>
References: <112928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112928#issuecomment-792223682
X-GitHub-Login: bmwiedemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you look at the `gzip` example linked in https://github.com/bmwiedemann/theunreproduciblepackage/tree/master/pgo you find that there is a way to make Profile-Guided-Optimizations deterministic without shipping pre-recorded profiling data.
You 'only' need to ensure that everything that happens in the profiling run is 100% deterministic.
gcc's profiling run includes compiling of gcc, so it might be easier to replace that with a carefully crafted script, that covers most relevant code in a fully deterministic way.
