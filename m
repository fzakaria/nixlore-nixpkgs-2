From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Tried to fix hspec dependency hell
Date: Sun, 26 Jun 2022 09:55:44 +0000
Message-ID: <179164.r1019400345@nixpkgs.nixlore.dev>
In-Reply-To: <179164@nixpkgs.nixlore.dev>
References: <179164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179164#pullrequestreview-1019400345
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

`hackage-packages.nix` is automatically generated and such changes would be rolled back.

If you want to get `hspec` 2.7 to work (which is currently only made available for the benefit of the elm compiler nixpkgs), you'd need to do so via overrides in `configuration-common.nix`. You can take inspiration from `pkgs/development/compilers/elm/default.nix`.

However, we follow stackage LTS which has already updated to hspec 2.8; getting packages to upgrade to hspec 2.8 or disabling tests is often an easier way to deal with such problems. We don't aim to have every version of every package working in general.
