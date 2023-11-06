From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] grc: add support for absolute store paths
Date: Mon, 06 Nov 2023 21:07:24 +0000
Message-ID: <256581.c1796456140@nixpkgs.nixlore.dev>
In-Reply-To: <256581@nixpkgs.nixlore.dev>
References: <256581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256581#issuecomment-1796456140
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

┌────
│ {
│   environment.systemPackages = [
│     (grc.overrideAttrs (old: {
│       postPatch = old.postPatch + ''
│         for f in colourfiles/conf.* ; do
│           substituteInPlace $f --replace what-ever you-want-it-to-be
│         done
│       '';
│     }))
│   ];
│ }
└────

The better way is of course to patch upstream to look in `/etc/grc' (or similar) for additional configuration files, so you can override things there.
