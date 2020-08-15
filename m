From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rustPlatform.buildRustPackage: Allow fetching `Cargo.lock` from a different URL
Date: Sat, 15 Aug 2020 20:29:41 +0000
Message-ID: <95331.c674444188@nixpkgs.nixlore.dev>
In-Reply-To: <95331@nixpkgs.nixlore.dev>
References: <95331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/95331#issuecomment-674444188
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I am just worried a bit that we clutter `buildRustPackage` with too many different options to do the same thing.

Agreed, though I don't think this is the case here as `cargoPatches` only accepts patches. Though I'm wondering if a `fileToPatch` library function might make sense (shouldn't be difficult to implement, basically something like `diff -u /dev/null ${file}` + correct file name and deterministic date)?

> If they would be merged into one hook [cargoDepsHook] than you could just do: [...] How does that sound?

LGTM, that would avoid having to combine two sources.

> Agreed; the solution in cargo-make is a little clunky, but probably adequate given that there aren't too many Rust apps missing cargo.lock in the first place?

If there aren't many packages that need to fetch a `Cargo.lock` file (I'm only aware of three so far but there should be at least a few more) then we can always just close this issue. Feel free to close it if you assume that this is the case ;)
