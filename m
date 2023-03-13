From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/top-level/config: add alwaysAllowSubstitutes
Date: Mon, 13 Mar 2023 21:06:05 +0000
Message-ID: <221048.c1466956741@nixpkgs.nixlore.dev>
In-Reply-To: <221048@nixpkgs.nixlore.dev>
References: <221048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221048#issuecomment-1466956741
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A Nix setting would be better, not only because of the rebuilds, but also because making sure to always set this config item is a pain, and it probably shouldn't be set by open source expressions.
Ideally we'd race the builder (and its substitution of its deps, etc) against direct substitution in Nix, so that nobody even needs to bother with any of this unnecessary config; neither at the `pkgs`/`config` nor at the derivation level.
