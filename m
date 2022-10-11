From: "takeda" <takeda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_teleport:_9.1.2_=E2=86=92_10.3.1,_enable_libfid?= =?utf-8?q?o2_support?=
Date: Tue, 11 Oct 2022 00:29:36 +0000
Message-ID: <194271.c1273941333@nixpkgs.nixlore.dev>
In-Reply-To: <194271@nixpkgs.nixlore.dev>
References: <194271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194271#issuecomment-1273941333
X-GitHub-Login: takeda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@andersk looks like this fixed it for me:

```nix
t = teleport.overrideAttrs (old: { buildInputs = old.buildInputs ++ [ darwin.apple_sdk.frameworks.AppKit ]; })
```

Can this be included? @06kellyjac @SuperSandro2000 ? From my experience it takes really long for my PRs to be included.
