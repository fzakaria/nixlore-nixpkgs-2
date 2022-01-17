From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] stdenv.mkDerivation: overlay style overridable recursive attributes
Date: Mon, 17 Jan 2022 16:33:47 +0000
Message-ID: <119942.c1014718769@nixpkgs.nixlore.dev>
In-Reply-To: <119942@nixpkgs.nixlore.dev>
References: <119942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119942#issuecomment-1014718769
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Are subsequent changes needed for buildPythonApplication, buildRustApplication and so on to support this?

It is compatible, so no change is necessary, but these functions may take advantage of it.

It seems that wiring around `mk-python-derivation.nix` could be simplified by reframing it as a "prototype" derivation (as in prototype inheritance), which is extended to become a specific python derivation. Perhaps `buildPythonApplication` could be backed by a prototype that is derived from the basic python prototype. I haven't tried this; it's probably not that simple, but if it is, it could be a significant simplification of the glue.

I can imagine that, to take full advantage of this, we'll want to add a new `mkDerivation` parameter to filter away some "local" or "intermediate" parameters that should not or can not be passed to `builtins.derivationStrict`. That is not the only solution though and it isn't necessary for this PR, so let's consider it in a follow-up PR.
