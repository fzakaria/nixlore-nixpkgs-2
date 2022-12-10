From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] build-support/rust: add cargoPurityFlag parameter
Date: Sat, 10 Dec 2022 11:19:54 +0000
Message-ID: <187838.c1345242382@nixpkgs.nixlore.dev>
In-Reply-To: <187838@nixpkgs.nixlore.dev>
References: <187838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187838#issuecomment-1345242382
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't see that we want to let people switch packages to offline as they'll never be switched back.

The motivating use is `[patch]` stanzas, which can't be used inside a derivation without `--offline`.

If the `[patch]` mapping were passed as an argument to `buildRustPackage`, and it used `--offline` if and only if the `[patch]` mapping is non-empty, would that resolve your concern?  Then people would be unable to use `--offline` except in situations where `--frozen` doesn't work at all.
