From: "ereslibre" <ereslibre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] staging-next 2023-08-30
Date: Mon, 04 Sep 2023 13:42:48 +0000
Message-ID: <252332.c1705300107@nixpkgs.nixlore.dev>
In-Reply-To: <252332@nixpkgs.nixlore.dev>
References: <252332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252332#issuecomment-1705300107
X-GitHub-Login: ereslibre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

wasmtime: I created https://github.com/NixOS/nixpkgs/pull/253265

This is an issue due to a limitation of `cargo-auditable`, used by the rust build-support infra. I am not familiar with the rust build-support, but I suspect bumping cargo_metadata to 0.17.0 at the [cargo-auditable](https://github.com/rust-secure-code/cargo-auditable/blob/da85607fb1a09435d77288ccf05a92b2e8ec3f71/cargo-auditable/Cargo.toml#L20) project will fix this issue, given this crate is using some new functionality on how to refer to dependencies and features with the `opt:` keyword.

The PR I created for wasmtime fixes the issue temporarily until cargo-auditable is fixed/bumped. I can look into that more in detail, and when the issue is fixed, we can get rid of the workaround I submitted at https://github.com/NixOS/nixpkgs/pull/253265
