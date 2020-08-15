From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rustPlatform.buildRustPackage: Allow fetching `Cargo.lock` from a different URL
Date: Sat, 15 Aug 2020 16:59:31 +0000
Message-ID: <95331.c674423249@nixpkgs.nixlore.dev>
In-Reply-To: <95331@nixpkgs.nixlore.dev>
References: <95331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/95331#issuecomment-674423249
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IIRC `cargoPatches` is run twice: once on your `src`, and once on your cargo vendor dir -- so the only thing it can meaningfully patch are your `Cargo.lock` or cargo vendor deps.

>  am just worried a bit that we clutter buildRustPackage with too many different options to do the same thing.

Agreed; the solution in `cargo-make` is a little clunky, but probably adequate given that there aren't too many Rust apps missing cargo.lock in the first place?
