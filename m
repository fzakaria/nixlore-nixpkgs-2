From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mindustry: build Arc from source
Date: Fri, 08 Jan 2021 03:54:46 +0000
Message-ID: <108274.c756530583@nixpkgs.nixlore.dev>
In-Reply-To: <108274@nixpkgs.nixlore.dev>
References: <108274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108274#issuecomment-756530583
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This works now, but the whole file definitely needs a cleanup because it is currently _very_ messy.
There are way too many fixed-output derivation hashes that need to be redone on every update. We should automate that with an update script (think nix-universal-prefetch) and also add a check that ensures the hash isn't outdated (like buildRustPackage does with the cargo vendor hash).
