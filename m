From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [staging] setup.sh: Support XDG_DATA_DIRS (bash completion in nix-shell)
Date: Thu, 19 Nov 2020 09:43:08 +0000
Message-ID: <103501.c730252889@nixpkgs.nixlore.dev>
In-Reply-To: <103501@nixpkgs.nixlore.dev>
References: <103501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103501#issuecomment-730252889
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> My understanding is that only nativeBuildInputs have shell completion from this, however, most examples use `buildInputs`.

That is correct. `buildInputs` shouldn't be loaded on `PATH` either. That is a legacy behavior.

The idea is that `XDG_DATA_DIRS` supports apps that run in the "current" context, `build` in our cross compilation terminology. `buildInputs` can, in general, only run in the `host` context. Loading these by default will cause issues with cross compilation.

This change does affect all derivations after all, for better or for worse. I'm hopeful but this needs testing.

Speaking of testing, on non-cross we should probably change or unset `XDG_DATA_DIRS` during `checkPhase` and `installCheckPhase`.

> I don't think this is a blocker, but we should probably update the documentation examples so that people get expected behavior

:100:. Should have been done with the introduction of cross compilation.
