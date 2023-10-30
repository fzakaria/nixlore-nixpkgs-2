From: "pjungkamp" <pjungkamp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Draft: oneVPL for intel gpu
Date: Mon, 30 Oct 2023 23:18:10 +0000
Message-ID: <242359.c1786193228@nixpkgs.nixlore.dev>
In-Reply-To: <242359@nixpkgs.nixlore.dev>
References: <242359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242359#issuecomment-1786193228
X-GitHub-Login: pjungkamp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Awesome!

My Nix Build Machine that was supposed to run jellyfin is currently down, so I lost sight of this issue...

I also took a look into intel-media-sdk, which can also discover the onevpl backend at runtime. This seems to be done by searching a path specified at build time (MODULES_PATH I think), where the media-sdk .so is installed into and the onevpl .so is searched for. Maybe we should also pull onevpl as an optional, default enabled dependency into the media sdk derivation. That would make all media sdk remaining consumers get the proper GPU acceleration on Alder Lake and newer.
