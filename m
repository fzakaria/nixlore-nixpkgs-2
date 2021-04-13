From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lorri: 1.3.1 -> 1.4.0
Date: Tue, 13 Apr 2021 13:17:48 +0000
Message-ID: <119114.c818728366@nixpkgs.nixlore.dev>
In-Reply-To: <119114@nixpkgs.nixlore.dev>
References: <119114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119114#issuecomment-818728366
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@deifactor Unfortunately, `overrideAttrs` doesn't do what you want on a package built with `buildRustPackage`. `buildRustPackage` wraps `mkDerivation` and `overrideAttrs` overrides that call to `mkDerivation` not the original call to `buildRustPackage`. I've opened #119332 to fix this. In the meantime, the easiest way for you to pull it in to your local repo is probably to cherry-pick the commit.
