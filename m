From: "hmenke" <hmenke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [20.09] zfs: 2.0.2 -> 2.0.3
Date: Mon, 15 Feb 2021 19:38:45 +0000
Message-ID: <113173.c779415833@nixpkgs.nixlore.dev>
In-Reply-To: <113173@nixpkgs.nixlore.dev>
References: <113173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113173#issuecomment-779415833
X-GitHub-Login: hmenke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jonringer Unrelated: We should do something about the darwin rebuilds.  The Haskell library `libzfs` and the package `sanoid` are marked for rebuild on darwin, even though OpenZFS doesn't even support macOS.  For `libzfs` we should adjust the `meta.platforms`  and for sanoid we should patch the source to use `/run/current-system/sw/bin/zfs` instead of depending on the `zfs` packages (which might be the wrong one if `boot.zfs.enableUnstable = true`).
