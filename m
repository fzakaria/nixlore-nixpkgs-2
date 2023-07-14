From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskell gio system dependency escalation
Date: Fri, 14 Jul 2023 23:47:01 +0000
Message-ID: <243553.c1636564264@nixpkgs.nixlore.dev>
In-Reply-To: <243553@nixpkgs.nixlore.dev>
References: <243553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/243553#issuecomment-1636564264
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am not aware of anything happening recently in this area.

`libpsl` is in `Requires.private` of `libsoup-2.4.pc` so it should not be needed unless doing static build (in which case `buildInputs` would [automatically be turned to propagated](https://github.com/NixOS/nixpkgs/blob/7764e28784180311051541497bc19a7ec890dbda/pkgs/stdenv/adapters.nix#L119)).

Unfortunately, `pkg-config` does not really define semantics of `Requires.private` so we have to [patch it](https://github.com/NixOS/nixpkgs/blob/7764e28784180311051541497bc19a7ec890dbda/pkgs/development/tools/misc/pkg-config/requires-private.patch) to behave consistently. Maybe cabal started handling pkg-config stuff itself with different interpretation of `Requires.private`?
