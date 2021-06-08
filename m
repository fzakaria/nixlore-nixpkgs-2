From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [darwin] rustPlatform.buildRustPackage: do not add libiconv to buildInputs
Date: Tue, 08 Jun 2021 08:09:35 +0000
Message-ID: <122231.c856556295@nixpkgs.nixlore.dev>
In-Reply-To: <122231@nixpkgs.nixlore.dev>
References: <122231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122231#issuecomment-856556295
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

0.2.95 was released two weeks ago, so taking this PR out of draft.

https://github.com/rust-lang/libc/releases/tag/0.2.95

This is the first version that does not unconditionally link `libiconv` on darwin.

Of course, downstream crates have to update to this version of the `libc` crate, but the number of crates requiring iconv on darwin should shrink drastically over time. For those that need it, we should have this dependency in their `buildInputs`, rather than having this in the `buildInputs` of every `buildRustPackage` derivation.
