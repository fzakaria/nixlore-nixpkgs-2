From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [23.05] erofs-utils: 1.6 -> 1.7
Date: Tue, 10 Oct 2023 12:44:22 +0000
Message-ID: <256937.c1755342268@nixpkgs.nixlore.dev>
In-Reply-To: <256937@nixpkgs.nixlore.dev>
References: <256937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256937#issuecomment-1755342268
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I bisected the failure of the hibernate nixos test in the nixos-unstable jobset on hydra down to this PR. Reverting the commit that bumps the version makes the test succeed again on my system.

With the commit included, I see errors like this:
```
erofs: (device vdb): erofs_read_inode: bogus i_mode (0) @ nid 0
```

Ping @vcunat
