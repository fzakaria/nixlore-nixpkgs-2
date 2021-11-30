From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] systemd-confinement: Fix with services using restrictive UMasks
Date: Tue, 30 Nov 2021 01:26:39 +0000
Message-ID: <147639.c982194026@nixpkgs.nixlore.dev>
In-Reply-To: <147639@nixpkgs.nixlore.dev>
References: <147639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147639#issuecomment-982194026
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Unfortunately I don't think that's something they'd backport, so we're still stuck for stable release for a while -- I'm thinking the workaround you suggested while ugly might be something we can do waiting for the proper fix? Not sure honestly...

Well, or we backport/apply the upstream fix to our version of systemd, which we then can drop when upgrading to either 249.X or 250. When using a restrictive `UMask` value, `/nix/store` is not the only path that could be bind-mounted, so our little workaround would need to include all those leading directories.
