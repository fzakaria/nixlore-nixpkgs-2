From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vscode.fhs: add buildFHSUserEnv wrapped version
Date: Wed, 04 Nov 2020 04:29:46 +0000
Message-ID: <99968.c721505507@nixpkgs.nixlore.dev>
In-Reply-To: <99968@nixpkgs.nixlore.dev>
References: <99968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99968#issuecomment-721505507
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The . in `vscode.fhs` kind of implies that `fhs` is an attribute of `vscode` and the only attributes I'd expect under a derivation are mkDerivation arguments and other implementation details. I think the two variants should be on the same level.

part of this too, is that vscodium would also received a wrapped version. I would have to do another `vscodium-fhs` to be consistent. And eventually, I would like the default `vscode` to "just work as expected". So I don't really want to have people rely on `vscode-fhs` always being present.

I could rename `fhs` to `fhs-wrapped` if that's more explicit as to what's going on

Most C compilers have a `.cc` attr which points to the unwrapped version, it's not the most common paradigm, but it does exist.
