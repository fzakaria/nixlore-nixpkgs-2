From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-auditable-cargo-wrapper: don't wrap if cargo-auditable is meta.broken
Date: Wed, 23 Aug 2023 20:02:59 +0000
Message-ID: <250615.c1690560847@nixpkgs.nixlore.dev>
In-Reply-To: <250615@nixpkgs.nixlore.dev>
References: <250615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250615#issuecomment-1690560847
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This change appears to break overlays that override cargo (such as fenix).

Yeah, well, `cargo-auditable-cargo-wrapper` broke overlays that disable `auditable` in non-`buildRustPackage` packages (like `librsvg`), which I think is more obnoxious.  Also, this doesn't break overlays that pass through the `auditable` flag; I'd say that's now part of what you need to do in order to override `cargo`.

> You can overlay `cargo-auditable-cargo-wrapper` to just `cargo`, and maybe also `buildRustPackage`

Until recently you only had to do one of those two things.

In the future will people have to do three things?

There needs to be one single place where users can opt out of this, instead of having to constantly track the development of a feature *simply to not use it*.

I welcome suggestions on alternative locations for that single point-of-opt-out.
