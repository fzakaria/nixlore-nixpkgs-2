From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.devpi-*: updates & broken test
Date: Sun, 13 Dec 2026 17:14:34 +0000
Message-ID: <584100.rc4905227625@nixpkgs.nixlore.dev>
In-Reply-To: <584100.rc4892369374@nixpkgs.nixlore.dev>
References: <584100@nixpkgs.nixlore.dev> <584100.rc4892369374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584100#discussion_r4905227625
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/devpi-client/package.nix b/pkgs/by-name/de/devpi-client/package.nix

We still need `skipBulkUpdate = true`

There's a fast update tool for Python that ignores `passthru.updateScript` and just grabs the latest release. If it's a monorepo, that can grab the wrong package and change your derivation to use the wrong prefix and version. That breaks p[when built and you're left stuck fixing it.
