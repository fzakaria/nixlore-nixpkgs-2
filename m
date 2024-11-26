From: "alberand" <alberand@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ccache doesn't work for linux kernel
Date: Tue, 26 Nov 2024 12:29:53 +0000
Message-ID: <153343.c2500671116@nixpkgs.nixlore.dev>
In-Reply-To: <153343@nixpkgs.nixlore.dev>
References: <153343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/153343#issuecomment-2500671116
X-GitHub-Login: alberand
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've had the same issues as  @jordanisaacs, and with a `set -ex` in `./scripts/as-version.sh` I found out the following error `ccache: permission denied`. For me it was wrong path in `export CCACHE_DIR=...`. 

Now kernel complies. Moreover, I see ccache stats changing with `watch nix-ccache --show-stats`. However, even simple commit to the kernel still causes a whole kernel recompile. This is also evident from ccache stats, as the only field growing is "Misses". Although, the "Hits" also seems to change but not a lot.

Rebuilding derivation which failed (kernel which doesn't compile) is working, though. I see a lot of Hits and not that many misses.

The setup is the same as describe by @jordanisaacs
