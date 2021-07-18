From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: My NixOS system reports incorrect hashes
Date: Sun, 18 Jul 2021 17:54:49 +0000
Message-ID: <129471.c882094794@nixpkgs.nixlore.dev>
In-Reply-To: <129471@nixpkgs.nixlore.dev>
References: <129471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/129471#issuecomment-882094794
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you only updated `rev` or `version` but not the `sha256` hash, you ran into the known issue that @jakobrs described. A design discussion to attempt to address this happened in [RFC 84](https://github.com/NixOS/rfcs/pull/84), concluding for now that it is best solved by changes in Nix itself.

If you got the `sha256` from a nix-prefetch-* tool, you may have found a bug. An example of the invocation would be helpful in this case.
