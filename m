From: "Fuuzetsu" <Fuuzetsu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildRustCrate does not support features with spaces
Date: Fri, 08 Apr 2022 03:35:03 +0000
Message-ID: <90605.c1092409045@nixpkgs.nixlore.dev>
In-Reply-To: <90605@nixpkgs.nixlore.dev>
References: <90605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/90605#issuecomment-1092409045
X-GitHub-Login: Fuuzetsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As of today/yesterday (Rust 1.60), this is a bigger problem because many features now look like `dep:foo/bar` and the colon breaks this code: 

https://github.com/NixOS/nixpkgs/blob/2e2b664a8f686d7bed0aed80c15170ecad2c95ed/pkgs/build-support/rust/build-rust-crate/configure-crate.nix#L179

Some issue as with a space really, need some sanitisation of feature names before they are exported as env vars.
