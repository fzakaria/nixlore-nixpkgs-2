From: "cideM" <cideM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] volta: init at 1.1.1
Date: Sat, 03 Jun 2023 08:08:14 +0000
Message-ID: <217233.c1574768254@nixpkgs.nixlore.dev>
In-Reply-To: <217233@nixpkgs.nixlore.dev>
References: <217233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217233#issuecomment-1574768254
X-GitHub-Login: cideM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm a little unsure if I still need `cargoHash`. My thinking is that now that I'm vendoring dependencies with `Cargo.lock` there shouldn't be a need to supply the `cargoHash` field any more. I removed it and ran `nixpkgs-review` and it seems to work without it as well.

I checked the source for `pkgs/build-support/rust/build-rust-package/default.nix` and it seems that `cargoHash` won't be necessary when using `importCargoLock`. I removed it.
