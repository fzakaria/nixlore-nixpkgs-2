From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildRustPackage() requires change of cargoDeps checksum when version changes
Date: Thu, 11 Feb 2021 12:27:38 +0000
Message-ID: <112763.c777417991@nixpkgs.nixlore.dev>
In-Reply-To: <112763@nixpkgs.nixlore.dev>
References: <112763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/112763#issuecomment-777417991
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The current behavior has benefits and downsides:

* Downside 1: you need to update `cargoSha256` even if the vendored dependencies don't change (as you describe).
* Downside 2: it goes against fixed-output derivations/content addressing, the vendored dependencies should be addressable by the content hash, not by the `name` of the derivation that uses them.
* Benefit: you cannot accidentally forget to update `cargoSha256`, since the output changes with the version bump.
