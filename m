From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] webkitgtk: fix on darwin
Date: Tue, 25 May 2021 15:25:14 +0000
Message-ID: <123298.c847968231@nixpkgs.nixlore.dev>
In-Reply-To: <123298@nixpkgs.nixlore.dev>
References: <123298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123298#issuecomment-847968231
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This looks suspicious
```
skipping impure path /private/tmp/nix-build-webkitgtk-2.32.1.drv-16/webkitgtk-2.32.1/Source/ThirdParty/xdgmime/src
skipping impure path /private/tmp/nix-build-webkitgtk-2.32.1.drv-16/webkitgtk-2.32.1/build
```

@babariviere Thank you so much, can you also run it with NIX_DEBUG=7. I wonder if we will somehow don't consider the `/private/tmp` case in
https://github.com/NixOS/nixpkgs/blob/5997f0dcd997adbbbc091a1271bdea38fb0ea44a/pkgs/build-support/wrapper-common/utils.bash#L99-L107
