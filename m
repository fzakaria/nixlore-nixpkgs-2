From: "Princemachiavelli" <Princemachiavelli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] meson: 0.57.1 -> 0.60.3, gst-plugins-base 1.18.4 -> 1.18.5
Date: Sun, 28 Nov 2021 05:40:28 +0000
Message-ID: <144779.c980843771@nixpkgs.nixlore.dev>
In-Reply-To: <144779@nixpkgs.nixlore.dev>
References: <144779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144779#issuecomment-980843771
X-GitHub-Login: Princemachiavelli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/mesonbuild/meson/commit/2c3a68bc30cf6e08c2e3b77b64718ef3a0e5d78c

Looks like meson added a step to run ldconfig to update the ld.so.cache cache. It looks like the return code of the subprocess which runs ldconfig shouldn't matter but I guess the Nix build process is somehow observing the error occur.

I also just updated the PR to reflect the release of meson 0.60.2 . I don't see any commits between 0.60.1 and 0.60.2 that address this issue but it can't hurt to try to replicate the issue on 0.60.2
