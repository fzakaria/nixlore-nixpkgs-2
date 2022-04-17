From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: golangci-lint does not build on darwin-x86_64 - undefined symbols
Date: Sun, 17 Apr 2022 05:44:21 +0000
Message-ID: <168984.c1100809230@nixpkgs.nixlore.dev>
In-Reply-To: <168984@nixpkgs.nixlore.dev>
References: <168984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/168984#issuecomment-1100809230
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The stdenv we use for `x86_64-darwin` is too old, currently it's 10.12. It failed to build in https://github.com/NixOS/nixpkgs/pull/166801, it should have been marked as broken then. e.g.

https://github.com/NixOS/nixpkgs/blob/385450ef639c222cb09399de024b42a9c217dd02/pkgs/tools/misc/dsq/default.nix#L56-L58
