From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Examples in NixOS options manual do not escape attribute names
Date: Fri, 14 Oct 2022 16:36:07 +0000
Message-ID: <195562.c1279229556@nixpkgs.nixlore.dev>
In-Reply-To: <195562@nixpkgs.nixlore.dev>
References: <195562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/195562#issuecomment-1279229556
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The logic should adhere to that of [`lib.strings.escapeNixIdentifier`](https://github.com/NixOS/nixpkgs/blob/671d37ac35195b6ac1da60e92f57828d598dd472/lib/strings.nix#L418-L421).

agreed. should probably be done in [`substSpecial`](https://github.com/NixOS/nixpkgs/blob/master/nixos/lib/make-options-doc/default.nix#L53) to solve the problem for all renderers at once. (`options.json` contains the examples as json objects, having the keys formatted properly there already seems preferrable over other solutions)
