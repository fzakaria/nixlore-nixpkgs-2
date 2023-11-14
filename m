From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] texstudio: add qtwayland as dependency
Date: Tue, 14 Nov 2023 10:58:57 +0000
Message-ID: <249937.c1809987076@nixpkgs.nixlore.dev>
In-Reply-To: <249937@nixpkgs.nixlore.dev>
References: <249937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249937#issuecomment-1809987076
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From @ajs124:
> Does that mean that every qt app that doesn't explicitly add qtwayland as a dependency runs through xwayland?

Yes, for QT6 programs. They will not run on Wayland, unless `qtwayland` is explicitly added as `buildInput`.  See https://github.com/NixOS/nixpkgs/issues/219724#issuecomment-1455518086. QT5 programs in Nix have qtwayland bundled due to historical reasons.

Based on this PR, I opened a similar PR at #267427 for adding wayland support to TeXworks.
